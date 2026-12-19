import 'package:flutter/material.dart';
import 'modul_01/modul_01_app.dart'; 
import 'modul_02/modul_02_app.dart';
import 'modul_03/modul_03_app.dart';
import 'modul_04/modul_04_app.dart';
import 'modul_05/modul_05_app.dart';


const int modulAktif = 7;

Widget _pilihModul() {
  switch (modulAktif) {
    case 1:
      return const Modul01App();
    case 2:
      return const Modul02App();
    case 3:
      return const Modul03App();
    case 4:
      return const Modul04App();
    case 5:
      return const Modul05App();
    default: 
      return const Modul01App();
  }
}

void main() {
  runApp(_pilihModul());
}
