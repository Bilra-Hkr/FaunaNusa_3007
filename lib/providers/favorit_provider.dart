import 'dart:async';

import 'package:flutter/foundation.dart';

import '../models/fauna.dart';
import '../models/favorit.dart';
import '../services/database_service.dart';
import '../services/firestore_service.dart';

/// Menyimpan daftar favorit di memori dan menyinkronkannya dengan SQLite.
/// BONUS 3 (Firestore): jika pengguna login, favorit juga disalin ke Firestore agar sama di perangkat lain.
class FavoritProvider extends ChangeNotifier {
  FavoritProvider({
    DatabaseService? db,
    this._cloud,
    Stream<String?>? uidStream,
  }) : _db = db ?? DatabaseService() {
    _uidSub = uidStream?.listen(_gantiPengguna);
  }

  final DatabaseService _db;
  final FirestoreService? _cloud;
  StreamSubscription<String?>? _uidSub;
  String? _uid;
  List<Favorit> _items = [];

  List<Favorit> get items => _items;

  bool isFavorit(int faunaId) => _items.any((f) => f.faunaId == faunaId);

  Future<void> muat() async {
    _items = await _db.ambilSemua();
    notifyListeners();
  }

  Future<void> tambah(Fauna fauna, String catatan) async {
    final favorit = Favorit.dariFauna(fauna, catatan.trim());
    await _db.tambah(favorit);
    _kirimKeCloud((uid) => _cloud!.simpan(uid, favorit));
    await muat();
  }

  /// Mengembalikan favorit yang baru dihapus (tombol Batalkan).
  Future<void> simpanUlang(Favorit favorit) async {
    await _db.tambah(favorit);
    _kirimKeCloud((uid) => _cloud!.simpan(uid, favorit));
    await muat();
  }

  Future<void> hapus(int faunaId) async {
    // Hapus dari memori dulu supaya Dismissible langsung hilang dari daftar.
    _items = _items.where((f) => f.faunaId != faunaId).toList();
    notifyListeners();
    await _db.hapus(faunaId);
    _kirimKeCloud((uid) => _cloud!.hapus(uid, faunaId));
  }

  Future<void> _gantiPengguna(String? uid) async {
    _uid = uid;
    if (uid == null) {
      await _db.hapusSemua();
      await muat();
    } else {
      await _sinkron(uid);
    }
  }

  /// BONUS 3 (Firestore): gabungkan favorit lokal dan cloud, lalu simpan hasilnya di kedua tempat.
  Future<void> _sinkron(String uid) async {
    final cloud = _cloud;
    if (cloud == null) return muat();
    try {
      final dariCloud = await cloud.ambilSemua(uid);
      final idCloud = dariCloud.map((f) => f.faunaId).toSet();
      for (final f in dariCloud) {
        await _db.tambah(f);
      }
      for (final f in await _db.ambilSemua()) {
        if (!idCloud.contains(f.faunaId)) {
          _kirimKeCloud((uid) => cloud.simpan(uid, f));
        }
      }
    } catch (e) {
      debugPrint('Sinkron Firestore gagal: $e');
    }
    await muat();
  }

  // BONUS 3 (Firestore): tidak ditunggu; saat offline Firestore mengantre tulisan dan mengirimnya nanti.
  void _kirimKeCloud(Future<void> Function(String uid) aksi) {
    final uid = _uid;
    if (_cloud == null || uid == null) return;
    unawaited(
      aksi(uid).catchError((Object e) => debugPrint('Firestore gagal: $e')),
    );
  }

  @override
  void dispose() {
    _uidSub?.cancel();
    super.dispose();
  }
}
