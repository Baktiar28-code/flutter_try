import 'package:flutter/material.dart';

import 'profile_screen.dart';

class Modul01App extends StatelessWidget {
  const Modul01App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Modul 01 — Widget Dasar',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0284C7)),
        useMaterial3: true,
      ),
      home: const ProfileScreen(),
    );
  }
}

void main() {
  runApp(const Modul01App());
}