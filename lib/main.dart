import 'package:flutter/material.dart';
import 'package:loakin_app/screen/splash_screen.dart'; // <-- Pastikan import splash_screen

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Loakin App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'jakartasans',
        scaffoldBackgroundColor: const Color(0xFFF9FAFB),
      ),
      home: const SplashScreen(), // <-- Ubah ke SplashScreen di sini
    );
  }
}
