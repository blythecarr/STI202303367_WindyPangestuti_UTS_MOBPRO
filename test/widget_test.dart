import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:personal_journal/pages/home_page.dart';

void main() {
  testWidgets('HomePage loads without crashing', (WidgetTester tester) async {
    // Pump HomePage inside a MaterialApp so AppBar/theme bekerja
    await tester.pumpWidget(const MaterialApp(home: HomePage()));

    // Beri waktu untuk build
    await tester.pumpAndSettle();

    // Cek kalau judul "Jurnal Pribadi" ada di widget tree
    expect(find.text('Jurnal Pribadi'), findsOneWidget);
  });
}
