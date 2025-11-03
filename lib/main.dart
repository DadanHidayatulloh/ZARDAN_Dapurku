import 'package:flutter/material.dart';
import 'pages/splash_page.dart';

void main() {
  runApp(const DapurkuApp());
}

class DapurkuApp extends StatelessWidget {
  const DapurkuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dapurku',
      theme: ThemeData(primarySwatch: Colors.orange, fontFamily: 'Poppins'),
      home: const SplashPage(),
    );
  }
}
