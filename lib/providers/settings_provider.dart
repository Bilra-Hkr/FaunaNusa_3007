import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Pengaturan aplikasi yang disimpan di shared_preferences.
class SettingsProvider extends ChangeNotifier {
  static const _keyTemaGelap = 'tema_gelap';

  bool _temaGelap = false;

  bool get temaGelap => _temaGelap;

  /// Membaca pilihan tema yang tersimpan saat aplikasi dibuka.
  Future<void> muat() async {
    final prefs = await SharedPreferences.getInstance();
    _temaGelap = prefs.getBool(_keyTemaGelap) ?? false;
    notifyListeners();
  }

  Future<void> ubahTemaGelap(bool nilai) async {
    _temaGelap = nilai;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyTemaGelap, nilai);
  }
}
