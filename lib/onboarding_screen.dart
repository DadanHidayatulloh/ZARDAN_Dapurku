import 'package:flutter/material.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> slides = [
      {
        "title": "Selamat Datang di Dapurku",
        "desc": "Temukan resep lezat setiap hari..",
      },
      {
        "title": "Buat Masakanmu Sendiri",
        "desc": "Ikuti langkah-langkah mudah dari para koki.",
      },
    ];

    return Scaffold(
      body: PageView.builder(
        itemCount: slides.length,
        itemBuilder: (context, index) {
          return Container(
            color: Colors.orange.shade50,
            padding: const EdgeInsets.all(30),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.local_dining, size: 120, color: Colors.orange),
                const SizedBox(height: 40),
                Text(
                  slides[index]['title']!,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                Text(
                  slides[index]['desc']!,
                  style: const TextStyle(fontSize: 16),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),
                if (index == slides.length - 1)
                  ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Masuk ke Beranda...')),
                      );
                    },
                    child: const Text("Mulai Sekarang"),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
