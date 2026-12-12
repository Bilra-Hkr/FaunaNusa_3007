import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/fauna.dart';

/// Mengambil data fauna dari REST API (file JSON di repo GitHub).
/// Dipisah dari widget supaya halaman tidak tahu urusan HTTP,
/// dan supaya bisa diganti versi palsu saat testing.
class FaunaService {
  static const String url =
      'https://raw.githubusercontent.com/Bilra-Hkr/FaunaNusa_3007/main/data/fauna.json';

  FaunaService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  Future<List<Fauna>> fetchFauna() async {
    try {
      final response = await _client
          .get(Uri.parse(url))
          .timeout(const Duration(seconds: 10));

      if (response.statusCode != 200) {
        throw FaunaException(
          'Server membalas dengan kode ${response.statusCode}.',
        );
      }

      final List<dynamic> data = jsonDecode(response.body) as List<dynamic>;
      return data
          .map((item) => Fauna.fromJson(item as Map<String, dynamic>))
          .toList();
    } on TimeoutException {
      throw FaunaException('Koneksi terlalu lama. Coba lagi.');
    } on http.ClientException {
      throw FaunaException('Tidak ada koneksi internet.');
    } on FormatException {
      throw FaunaException('Format data dari server tidak valid.');
    }
  }
}

/// Error dengan pesan bahasa Indonesia untuk ditampilkan ke pengguna.
class FaunaException implements Exception {
  FaunaException(this.message);

  final String message;

  @override
  String toString() => message;
}
