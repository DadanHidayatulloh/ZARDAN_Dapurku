import 'package:flutter/material.dart';
import '../models/resep.dart';
import 'detail_resep_page.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final List<Resep> resepList = [
    Resep(
      nama: 'Nasi Goreng Spesial',
      gambar: 'assets/images/nasigoreng.jpg',
      deskripsi:
          'Nasi goreng spesial dengan telur, ayam, dan bumbu khas Indonesia.',
      waktu: '20 menit',
      porsi: '2 porsi',
      bahan: [
        '2 piring nasi putih',
        '2 butir telur',
        '3 siung bawang putih, cincang halus',
        '1 batang daun bawang, iris halus',
        '3 sdm kecap manis',
        'Garam dan lada secukupnya',
        'Minyak untuk menumis',
      ],
      langkah: [
        'Panaskan minyak, tumis bawang putih hingga harum.',
        'Masukkan telur, orak-arik hingga matang.',
        'Tambahkan nasi putih dan aduk rata.',
        'Masukkan kecap manis, garam, dan lada.',
        'Tambahkan daun bawang, aduk hingga merata.',
        'Sajikan hangat dengan acar dan kerupuk.',
      ],
    ),
    Resep(
      nama: 'Mie Goreng Jawa',
      gambar: 'assets/images/miegoreng.jpg',
      deskripsi: 'Mie goreng lezat dengan ayam dan bumbu khas Jawa.',
      waktu: '25 menit',
      porsi: '3 porsi',
      bahan: [
        '1 bungkus mie telur',
        '100 gram ayam suwir',
        '2 butir telur',
        '3 siung bawang putih',
        '2 sdm kecap manis',
        'Garam dan lada secukupnya',
      ],
      langkah: [
        'Rebus mie hingga matang, tiriskan.',
        'Tumis bawang putih hingga harum.',
        'Masukkan ayam suwir dan telur, aduk rata.',
        'Tambahkan mie dan kecap manis.',
        'Aduk rata hingga bumbu meresap.',
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Dapurku"),
        backgroundColor: Colors.orange,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: resepList.length,
        itemBuilder: (context, index) {
          final resep = resepList[index];
          return Card(
            elevation: 5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            margin: const EdgeInsets.symmetric(vertical: 10),
            child: InkWell(
              borderRadius: BorderRadius.circular(15),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailResepPage(resep: resep),
                  ),
                );
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(15),
                    ),
                    child: Image.asset(
                      resep.gambar,
                      width: double.infinity,
                      height: 180,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          resep.nama,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          resep.deskripsi,
                          style: TextStyle(color: Colors.grey[700]),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            const Icon(
                              Icons.timer,
                              size: 16,
                              color: Colors.orange,
                            ),
                            const SizedBox(width: 4),
                            Text(resep.waktu),
                            const SizedBox(width: 10),
                            const Icon(
                              Icons.restaurant_menu,
                              size: 16,
                              color: Colors.orange,
                            ),
                            const SizedBox(width: 4),
                            Text(resep.porsi),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
