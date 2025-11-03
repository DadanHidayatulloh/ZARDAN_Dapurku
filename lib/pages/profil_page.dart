import 'package:flutter/material.dart';
import 'tambah_resep_page.dart';

class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircleAvatar(
            radius: 50,
            backgroundImage: AssetImage('assets/images/logo_dapurku.png'),
          ),
          const SizedBox(height: 12),
          const Text(
            "Wildan Jauhari",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const TambahResepPage()),
              );
            },
            icon: const Icon(Icons.add),
            label: const Text("Tambah Resep"),
          ),
        ],
      ),
    );
  }
}
