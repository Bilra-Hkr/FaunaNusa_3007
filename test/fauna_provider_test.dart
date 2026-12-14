import 'package:flutter_test/flutter_test.dart';

import 'package:faunanusa_3007/providers/fauna_provider.dart';
import 'package:faunanusa_3007/services/fauna_service.dart';

import 'fakes/fake_fauna_service.dart';

void main() {
  group('FaunaProvider', () {
    test('keadaan awal adalah loading', () {
      final provider = FaunaProvider(service: FakeFaunaService());
      expect(provider.status, FaunaStatus.loading);
    });

    test('data berhasil dimuat -> loaded', () async {
      final provider = FaunaProvider(
        service: FakeFaunaService(data: [contohFauna(1), contohFauna(2)]),
      );
      await provider.loadFauna();

      expect(provider.status, FaunaStatus.loaded);
      expect(provider.items.length, 2);
    });

    test('data kosong -> empty', () async {
      final provider = FaunaProvider(service: FakeFaunaService());
      await provider.loadFauna();

      expect(provider.status, FaunaStatus.empty);
    });

    test('service error -> error dengan pesannya', () async {
      final provider = FaunaProvider(
        service: FakeFaunaService(
          error: FaunaException('Tidak ada koneksi internet.'),
        ),
      );
      await provider.loadFauna();

      expect(provider.status, FaunaStatus.error);
      expect(provider.errorMessage, 'Tidak ada koneksi internet.');
    });

    test('filter pulau hanya menampilkan pulau yang dipilih', () async {
      final provider = FaunaProvider(
        service: FakeFaunaService(
          data: [
            contohFauna(1, pulau: 'Jawa'),
            contohFauna(2, pulau: 'Bali'),
            contohFauna(3, pulau: 'Jawa'),
          ],
        ),
      );
      await provider.loadFauna();

      expect(provider.daftarPulau, ['Semua', 'Bali', 'Jawa']);

      provider.pilihPulau('Jawa');
      expect(provider.items.length, 2);

      provider.pilihPulau(FaunaProvider.semua);
      expect(provider.items.length, 3);
    });

    test('pencarian nama digabung dengan filter pulau', () async {
      final provider = FaunaProvider(
        service: FakeFaunaService(
          data: [
            contohFauna(1, pulau: 'Jawa'),
            contohFauna(2, pulau: 'Bali'),
            contohFauna(12, pulau: 'Jawa'),
          ],
        ),
      );
      await provider.loadFauna();

      provider.cari('fauna 1');
      expect(provider.items.map((f) => f.id), [1, 12]);

      provider.pilihPulau('Bali');
      expect(provider.items, isEmpty);

      provider.cari('');
      expect(provider.items.map((f) => f.id), [2]);
    });

    test('data berhasil disimpan ke cache', () async {
      final cache = FakeFaunaCache();
      final provider = FaunaProvider(
        service: FakeFaunaService(data: [contohFauna(1), contohFauna(2)]),
        cache: cache,
      );
      await provider.loadFauna();

      expect(cache.tersimpan.length, 2);
      expect(provider.offline, isFalse);
    });

    test('API gagal -> tampilkan data cache dalam mode offline', () async {
      final provider = FaunaProvider(
        service: FakeFaunaService(
          error: FaunaException('Tidak ada koneksi internet.'),
        ),
        cache: FakeFaunaCache([contohFauna(7)]),
      );
      await provider.loadFauna();

      expect(provider.status, FaunaStatus.loaded);
      expect(provider.offline, isTrue);
      expect(provider.items.single.id, 7);
      expect(provider.errorMessage, 'Tidak ada koneksi internet.');
    });
  });
}
