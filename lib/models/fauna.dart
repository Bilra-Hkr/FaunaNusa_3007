/// Satu data hewan dari fauna.json.
class Fauna {
  final int id;
  final String slug;
  final String nama;
  final String namaLatin;
  final String pulau;
  final String habitat;
  final String statusKonservasi; // kode IUCN, misal "CR"
  final String statusLabel; // misal "Kritis"
  final String deskripsi;
  final String gambar; // URL foto

  const Fauna({
    required this.id,
    required this.slug,
    required this.nama,
    required this.namaLatin,
    required this.pulau,
    required this.habitat,
    required this.statusKonservasi,
    required this.statusLabel,
    required this.deskripsi,
    required this.gambar,
  });

  /// Mengubah satu objek JSON (Map) menjadi objek Fauna.
  factory Fauna.fromJson(Map<String, dynamic> json) {
    return Fauna(
      id: json['id'] as int,
      slug: json['slug'] as String,
      nama: json['nama'] as String,
      namaLatin: json['namaLatin'] as String,
      pulau: json['pulau'] as String,
      habitat: json['habitat'] as String,
      statusKonservasi: json['statusKonservasi'] as String,
      statusLabel: json['statusLabel'] as String,
      deskripsi: json['deskripsi'] as String,
      gambar: json['gambar'] as String,
    );
  }
}
