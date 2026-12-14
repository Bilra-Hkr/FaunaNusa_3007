/// Satu data hewan dari fauna.json.
class Fauna {
  final int id;
  final String slug;
  final String nama;
  final String namaLatin;
  final String pulau;
  final String habitat;
  final String statusKonservasi; // kode IUCN
  final String statusLabel;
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

  /// BONUS 2 (cache offline): kebalikan fromJson, dipakai untuk menyimpan cache offline.
  Map<String, dynamic> toJson() => {
    'id': id,
    'slug': slug,
    'nama': nama,
    'namaLatin': namaLatin,
    'pulau': pulau,
    'habitat': habitat,
    'statusKonservasi': statusKonservasi,
    'statusLabel': statusLabel,
    'deskripsi': deskripsi,
    'gambar': gambar,
  };
}
