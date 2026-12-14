import 'package:flutter/foundation.dart';

import '../models/fauna.dart';
import '../services/fauna_cache.dart';
import '../services/fauna_service.dart';

/// Empat keadaan halaman Jelajah.
enum FaunaStatus { loading, error, empty, loaded }

/// Menyimpan daftar fauna dan keadaannya, lalu memberi tahu
/// widget yang mendengarkan (notifyListeners) setiap ada perubahan.
class FaunaProvider extends ChangeNotifier {
  FaunaProvider({FaunaService? service, this._cache})
    : _service = service ?? FaunaService();

  static const semua = 'Semua';

  final FaunaService _service;
  // BONUS 2 (cache offline): SQLite untuk data API terakhir.
  final FaunaCache? _cache;

  FaunaStatus _status = FaunaStatus.loading;
  List<Fauna> _items = [];
  String _errorMessage = '';
  String _pulauTerpilih = semua;
  // BONUS 1 (debounce): kata kunci dari kolom pencarian.
  String _kataKunci = '';
  bool _offline = false;

  FaunaStatus get status => _status;
  String get errorMessage => _errorMessage;
  String get pulauTerpilih => _pulauTerpilih;
  String get kataKunci => _kataKunci;

  /// true jika data yang tampil berasal dari cache karena API gagal.
  bool get offline => _offline;

  /// Daftar fauna setelah difilter pulau dan kata kunci pencarian.
  List<Fauna> get items {
    final kunci = _kataKunci.toLowerCase();
    return _items.where((f) {
      final cocokPulau = _pulauTerpilih == semua || f.pulau == _pulauTerpilih;
      final cocokNama =
          kunci.isEmpty ||
          f.nama.toLowerCase().contains(kunci) ||
          f.namaLatin.toLowerCase().contains(kunci);
      return cocokPulau && cocokNama;
    }).toList();
  }

  /// Pilihan chip: "Semua" lalu nama pulau unik dari data.
  List<String> get daftarPulau {
    final pulau = _items.map((f) => f.pulau).toSet().toList()..sort();
    return [semua, ...pulau];
  }

  void pilihPulau(String pulau) {
    _pulauTerpilih = pulau;
    notifyListeners();
  }

  /// BONUS 1 (debounce): dipanggil kolom pencarian setelah jeda 400 ms.
  void cari(String kataKunci) {
    _kataKunci = kataKunci.trim();
    notifyListeners();
  }

  /// Dipanggil saat halaman dibuka dan saat tombol Coba Lagi ditekan.
  Future<void> loadFauna() async {
    _status = FaunaStatus.loading;
    notifyListeners();
    await _ambilData();
  }

  /// Dipanggil saat tarik untuk muat ulang: data lama tetap tampil
  /// selama mengambil data baru, jadi tidak perlu spinner besar.
  Future<void> refresh() => _ambilData();

  Future<void> _ambilData() async {
    try {
      _items = await _service.fetchFauna();
      _offline = false;
      _status = _items.isEmpty ? FaunaStatus.empty : FaunaStatus.loaded;
    } catch (e) {
      _errorMessage = e.toString();
      // BONUS 2 (cache offline): API gagal, tampilkan data terakhir dari SQLite.
      final cache = await _bacaCache();
      if (cache.isNotEmpty) {
        _items = cache;
        _offline = true;
        _status = FaunaStatus.loaded;
      } else {
        _status = FaunaStatus.error;
      }
    }
    notifyListeners();
    if (!_offline && _items.isNotEmpty) await _simpanCache();
  }

  // Gagal menyimpan cache tidak boleh mengganggu tampilan data.
  Future<void> _simpanCache() async {
    try {
      await _cache?.simpanCache(_items);
    } catch (_) {}
  }

  Future<List<Fauna>> _bacaCache() async {
    try {
      return await _cache?.ambilCache() ?? [];
    } catch (_) {
      return [];
    }
  }
}
