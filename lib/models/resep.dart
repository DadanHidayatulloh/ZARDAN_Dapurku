class Resep {
  final String nama;
  final String gambar;
  final String deskripsi;
  final List<String> bahan;
  final List<String> langkah;
  final String waktu;
  final String porsi;

  Resep({
    required this.nama,
    required this.gambar,
    required this.deskripsi,
    required this.bahan,
    required this.langkah,
    required this.waktu,
    required this.porsi,
  });
}
