import 'package:faunanusa_3007/models/fauna.dart';
import 'package:faunanusa_3007/services/fauna_cache.dart';
import 'package:faunanusa_3007/services/fauna_service.dart';

/// Contoh data untuk test.
Fauna contohFauna(int id, {String pulau = 'Jawa'}) => Fauna(
  id: id,
  slug: 'fauna-$id',
  nama: 'Fauna $id',
  namaLatin: 'Latina $id',
  pulau: pulau,
  habitat: 'Hutan',
  statusKonservasi: 'CR',
  statusLabel: 'Kritis',
  deskripsi: 'Deskripsi $id',
  gambar: 'https://contoh.id/$id.jpg',
);

/// Service palsu: tidak memanggil internet, hasilnya bisa diatur dari test.
class FakeFaunaService extends FaunaService {
  FakeFaunaService({this.data = const [], this.error});

  final List<Fauna> data;
  final Exception? error;
  int jumlahPanggilan = 0;

  @override
  Future<List<Fauna>> fetchFauna() async {
    jumlahPanggilan++;
    if (error != null) throw error!;
    return data;
  }
}

/// Cache palsu di memori sebagai pengganti tabel SQLite.
class FakeFaunaCache implements FaunaCache {
  FakeFaunaCache([List<Fauna> awal = const []]) : tersimpan = awal;

  List<Fauna> tersimpan;

  @override
  Future<void> simpanCache(List<Fauna> data) async => tersimpan = data;

  @override
  Future<List<Fauna>> ambilCache() async => tersimpan;
}
