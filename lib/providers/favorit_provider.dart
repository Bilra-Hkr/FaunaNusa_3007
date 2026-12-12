import 'package:flutter/foundation.dart';

import '../models/fauna.dart';
import '../models/favorit.dart';
import '../services/database_service.dart';

/// Menyimpan daftar favorit di memori dan menyinkronkannya dengan SQLite.
/// Dipakai di halaman Detail (tombol Simpan) dan halaman Favorit.
class FavoritProvider extends ChangeNotifier {
  FavoritProvider({DatabaseService? db}) : _db = db ?? DatabaseService();

  final DatabaseService _db;
  List<Favorit> _items = [];

  List<Favorit> get items => _items;

  bool isFavorit(int faunaId) => _items.any((f) => f.faunaId == faunaId);

  Future<void> muat() async {
    _items = await _db.ambilSemua();
    notifyListeners();
  }

  Future<void> tambah(Fauna fauna, String catatan) async {
    await _db.tambah(Favorit.dariFauna(fauna, catatan.trim()));
    await muat();
  }

  /// Mengembalikan favorit yang baru dihapus (tombol Batalkan).
  Future<void> simpanUlang(Favorit favorit) async {
    await _db.tambah(favorit);
    await muat();
  }

  Future<void> hapus(int faunaId) async {
    // Hapus dari memori dulu supaya Dismissible langsung hilang dari daftar.
    _items = _items.where((f) => f.faunaId != faunaId).toList();
    notifyListeners();
    await _db.hapus(faunaId);
  }
}
