import 'fauna.dart';

/// Satu baris di tabel favorit (SQLite): data ringkas fauna + catatan pribadi.
class Favorit {
  final int faunaId;
  final String nama;
  final String namaLatin;
  final String pulau;
  final String gambar;
  final String catatan;

  const Favorit({
    required this.faunaId,
    required this.nama,
    required this.namaLatin,
    required this.pulau,
    required this.gambar,
    required this.catatan,
  });

  factory Favorit.dariFauna(Fauna fauna, String catatan) {
    return Favorit(
      faunaId: fauna.id,
      nama: fauna.nama,
      namaLatin: fauna.namaLatin,
      pulau: fauna.pulau,
      gambar: fauna.gambar,
      catatan: catatan,
    );
  }

  /// Baris database (Map) -> objek Favorit.
  factory Favorit.fromMap(Map<String, dynamic> map) {
    return Favorit(
      faunaId: map['fauna_id'] as int,
      nama: map['nama'] as String,
      namaLatin: map['nama_latin'] as String,
      pulau: map['pulau'] as String,
      gambar: map['gambar'] as String,
      catatan: map['catatan'] as String,
    );
  }

  /// Objek Favorit -> Map untuk disimpan ke database.
  Map<String, dynamic> toMap() {
    return {
      'fauna_id': faunaId,
      'nama': nama,
      'nama_latin': namaLatin,
      'pulau': pulau,
      'gambar': gambar,
      'catatan': catatan,
    };
  }
}
