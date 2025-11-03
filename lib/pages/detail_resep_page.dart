import 'package:flutter/material.dart';
import '../models/resep.dart';
import '../utils/app_colors.dart';

class DetailResepPage extends StatelessWidget {
  final Resep resep;
  const DetailResepPage({super.key, required this.resep});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(resep.nama),
        backgroundColor: AppColors.primary,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // pastikan resep.gambar valid dan terdaftar di pubspec.yaml
            Image.asset(
              resep.gambar,
              width: double.infinity,
              height: 220,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    resep.nama,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(resep.deskripsi),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Icon(Icons.timer, color: AppColors.primary),
                      const SizedBox(width: 5),
                      Text(resep.waktu),
                      const SizedBox(width: 20),
                      Icon(Icons.restaurant_menu, color: AppColors.primary),
                      const SizedBox(width: 5),
                      Text(resep.porsi),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "Bahan-bahan",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  // gunakan .toList() agar jelas kita menghasilkan List<Widget>
                  ...resep.bahan.map((bahan) {
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(
                        Icons.check_circle_outline,
                        color: AppColors.primary,
                      ),
                      title: Text(bahan),
                    );
                  }).toList(),
                  const SizedBox(height: 20),
                  const Text(
                    "Langkah-langkah",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  ...resep.langkah.asMap().entries.map((entry) {
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: CircleAvatar(
                        backgroundColor: AppColors.primary,
                        radius: 12,
                        child: Text(
                          '${entry.key + 1}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      title: Text(entry.value),
                    );
                  }).toList(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
