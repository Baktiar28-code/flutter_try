import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:poliwangi_academic_dashboard/modul_02/modul_02_app.dart';

void main() {
  testWidgets('Dashboard Modul 02 tampil dan tema dapat diganti',
      (WidgetTester tester) async {
    await tester.pumpWidget(const Modul02App());

    // Judul AppBar tampil.
    expect(find.text('Dashboard Akademik TRPL'), findsOneWidget);

    // Awalnya mode terang: ikon yang tampil adalah bulan.
    expect(find.byIcon(Icons.dark_mode_rounded), findsOneWidget);

    // Ketuk ikon, lalu ikon berganti menjadi matahari.
    await tester.tap(find.byIcon(Icons.dark_mode_rounded));
    await tester.pump();

    expect(find.byIcon(Icons.light_mode_rounded), findsOneWidget);
    expect(find.byIcon(Icons.dark_mode_rounded), findsNothing);
  });
}