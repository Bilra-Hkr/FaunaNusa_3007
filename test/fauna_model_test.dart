import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:faunanusa_3007/models/fauna.dart';
import 'package:faunanusa_3007/services/fauna_service.dart';

const _contohJson = {
  'id': 1,
  'slug': 'komodo',
  'nama': 'Komodo',
  'namaLatin': 'Varanus komodoensis',
  'pulau': 'Nusa Tenggara',
  'habitat': 'Sabana dan hutan kering',
  'statusKonservasi': 'EN',
  'statusLabel': 'Genting',
  'deskripsi': 'Kadal terbesar di dunia.',
  'gambar': 'https://contoh.id/komodo.jpg',
};

void main() {
  group('Fauna.fromJson', () {
    test('mengisi semua field dari JSON', () {
      final fauna = Fauna.fromJson(_contohJson);

      expect(fauna.id, 1);
      expect(fauna.nama, 'Komodo');
      expect(fauna.namaLatin, 'Varanus komodoensis');
      expect(fauna.pulau, 'Nusa Tenggara');
      expect(fauna.statusKonservasi, 'EN');
      expect(fauna.statusLabel, 'Genting');
      expect(fauna.gambar, 'https://contoh.id/komodo.jpg');
    });
  });

  group('FaunaService', () {
    test('status 200 menghasilkan daftar Fauna', () async {
      // MockClient: pura-pura jadi server, tanpa internet.
      final client = MockClient(
        (request) async => http.Response(jsonEncode([_contohJson]), 200),
      );
      final hasil = await FaunaService(client: client).fetchFauna();

      expect(hasil.length, 1);
      expect(hasil.first.nama, 'Komodo');
    });

    test('status selain 200 melempar FaunaException', () async {
      final client = MockClient((request) async => http.Response('', 500));

      expect(
        () => FaunaService(client: client).fetchFauna(),
        throwsA(isA<FaunaException>()),
      );
    });
  });
}
