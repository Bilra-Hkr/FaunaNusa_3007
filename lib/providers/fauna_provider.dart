import 'package:flutter/foundation.dart';

import '../models/fauna.dart';
import '../services/fauna_service.dart';

/// Empat keadaan halaman Jelajah.
enum FaunaStatus { loading, error, empty, loaded }

/// Menyimpan daftar fauna dan keadaannya, lalu memberi tahu
/// widget yang mendengarkan (notifyListeners) setiap ada perubahan.
class FaunaProvider extends ChangeNotifier {
  FaunaProvider({FaunaService? service}) : _service = service ?? FaunaService();

  static const semua = 'Semua';

  final FaunaService _service;

  FaunaStatus _status = FaunaStatus.loading;
  List<Fauna> _items = [];
  String _errorMessage = '';
  String _pulauTerpilih = semua;

  FaunaStatus get status => _status;
  String get errorMessage => _errorMessage;
  String get pulauTerpilih => _pulauTerpilih;

  /// Daftar fauna setelah difilter sesuai pulau yang dipilih.
  List<Fauna> get items => _pulauTerpilih == semua
      ? _items
      : _items.where((f) => f.pulau == _pulauTerpilih).toList();

  /// Pilihan chip: "Semua" lalu nama pulau unik dari data.
  List<String> get daftarPulau {
    final pulau = _items.map((f) => f.pulau).toSet().toList()..sort();
    return [semua, ...pulau];
  }

  void pilihPulau(String pulau) {
    _pulauTerpilih = pulau;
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
      _status = _items.isEmpty ? FaunaStatus.empty : FaunaStatus.loaded;
    } catch (e) {
      _errorMessage = e.toString();
      _status = FaunaStatus.error;
    }
    notifyListeners();
  }
}
