import 'package:flutter/foundation.dart';

import '../models/fauna.dart';
import '../services/fauna_service.dart';

/// Empat keadaan halaman Jelajah.
enum FaunaStatus { loading, error, empty, loaded }

/// Menyimpan daftar fauna dan keadaannya, lalu memberi tahu
/// widget yang mendengarkan (notifyListeners) setiap ada perubahan.
class FaunaProvider extends ChangeNotifier {
  FaunaProvider({FaunaService? service}) : _service = service ?? FaunaService();

  final FaunaService _service;

  FaunaStatus _status = FaunaStatus.loading;
  List<Fauna> _items = [];
  String _errorMessage = '';

  FaunaStatus get status => _status;
  List<Fauna> get items => _items;
  String get errorMessage => _errorMessage;

  /// Dipanggil saat halaman dibuka dan saat tombol Coba Lagi ditekan.
  Future<void> loadFauna() async {
    _status = FaunaStatus.loading;
    notifyListeners();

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
