class Resep {
  final String nama;
  final String gambar;
  final String deskripsi;
  final String waktu;
  final String porsi;
  final List<String> bahan;
  final List<String> langkah;

  Resep({
    required this.nama,
    required this.gambar,
    required this.deskripsi,
    required this.waktu,
    required this.porsi,
    required this.bahan,
    required this.langkah,
  });
}

final List<Resep> daftarResep = [
  Resep(
    nama: 'Nasi Goreng Spesial',
    gambar: 'assets/images/nasigoreng.jpg',
    deskripsi: 'Nasi goreng dengan cita rasa khas Indonesia.',
    waktu: '15 menit',
    porsi: '2 porsi',
    bahan: [
      '2 piring nasi putih',
      '2 butir telur',
      '3 siung bawang putih',
      'Kecap manis, garam, lada secukupnya',
    ],
    langkah: [
      'Panaskan minyak, tumis bawang putih hingga harum.',
      'Masukkan telur, orak-arik hingga matang.',
      'Tambahkan nasi, bumbui dengan kecap, garam, dan lada.',
      'Aduk rata dan sajikan hangat.',
    ],
  ),
  Resep(
    nama: 'Mie Goreng Jawa',
    gambar: 'assets/images/miegoreng.jpg',
    deskripsi: 'Mie goreng pedas manis khas Jawa.',
    waktu: '20 menit',
    porsi: '1 porsi',
    bahan: [
      '1 bungkus mie telur',
      '1 butir telur ayam',
      '2 siung bawang putih',
      'Sawi dan kol secukupnya',
      'Kecap manis, garam, dan sambal',
    ],
    langkah: [
      'Rebus mie hingga matang, tiriskan.',
      'Tumis bawang putih, masukkan telur dan sayuran.',
      'Tambahkan mie dan bumbu, aduk hingga rata.',
    ],
  ),
];
