import 'package:flutter/material.dart';

import 'modul_04/screens/announcement_list_screen.dart';

void main() {
  runApp(const Modul04App());
}

class Modul04App extends StatelessWidget {
  const Modul04App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Portal Pengumuman TRPL',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const AnnouncementListScreen(),
    );
  }
}