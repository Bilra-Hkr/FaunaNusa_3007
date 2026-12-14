import 'dart:convert';

import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/fauna.dart';
import '../models/favorit.dart';
import 'fauna_cache.dart';

/// Mengelola database SQLite lokal: tabel favorit dan cache data API.
class DatabaseService implements FaunaCache {
  static Database? _db;

  /// Membuka database sekali saja, lalu dipakai ulang.
  Future<Database> get database async {
    _db ??= await _bukaDatabase();
    return _db!;
  }

  Future<Database> _bukaDatabase() async {
    final path = join(await getDatabasesPath(), 'faunanusa.db');
    return openDatabase(
      path,
      version: 2,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE favorit (
            fauna_id INTEGER PRIMARY KEY,
            nama TEXT NOT NULL,
            nama_latin TEXT NOT NULL,
            pulau TEXT NOT NULL,
            gambar TEXT NOT NULL,
            catatan TEXT NOT NULL
          )
        ''');
        await _buatTabelCache(db);
      },
      // BONUS 2 (cache offline): versi 2 menambah tabel cache tanpa menghapus data favorit yang sudah ada.
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) await _buatTabelCache(db);
      },
    );
  }

  Future<void> _buatTabelCache(Database db) {
    return db.execute('''
      CREATE TABLE cache_fauna (
        id INTEGER PRIMARY KEY,
        data_json TEXT NOT NULL,
        disimpan_pada TEXT NOT NULL
      )
    ''');
  }

  Future<List<Favorit>> ambilSemua() async {
    final db = await database;
    final rows = await db.query('favorit', orderBy: 'nama ASC');
    return rows.map(Favorit.fromMap).toList();
  }

  Future<void> tambah(Favorit favorit) async {
    final db = await database;
    await db.insert(
      'favorit',
      favorit.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> hapus(int faunaId) async {
    final db = await database;
    await db.delete('favorit', where: 'fauna_id = ?', whereArgs: [faunaId]);
  }

  /// BONUS 3 (Firestore): dipanggil saat logout supaya favorit akun lain tidak tampil.
  Future<void> hapusSemua() async {
    final db = await database;
    await db.delete('favorit');
  }

  /// BONUS 2 (cache offline): cache hanya satu baris (id = 1) berisi seluruh respons API terakhir.
  @override
  Future<void> simpanCache(List<Fauna> data) async {
    final db = await database;
    await db.insert('cache_fauna', {
      'id': 1,
      'data_json': jsonEncode(data.map((f) => f.toJson()).toList()),
      'disimpan_pada': DateTime.now().toIso8601String(),
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  @override
  Future<List<Fauna>> ambilCache() async {
    final db = await database;
    final rows = await db.query('cache_fauna', where: 'id = 1');
    if (rows.isEmpty) return [];
    final list = jsonDecode(rows.first['data_json'] as String) as List<dynamic>;
    return list
        .map((item) => Fauna.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
