import 'package:flutter/material.dart';
import 'splash_screen.dart';

void main() {
  runApp(const DapurkuApp());
}

class DapurkuApp extends StatelessWidget {
  const DapurkuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}
