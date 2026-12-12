import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/favorit.dart';

/// Mengelola database SQLite lokal untuk tabel favorit.
class DatabaseService {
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
      version: 1,
      onCreate: (db, version) {
        return db.execute('''
          CREATE TABLE favorit (
            fauna_id INTEGER PRIMARY KEY,
            nama TEXT NOT NULL,
            nama_latin TEXT NOT NULL,
            pulau TEXT NOT NULL,
            gambar TEXT NOT NULL,
            catatan TEXT NOT NULL
          )
        ''');
      },
    );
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
}
