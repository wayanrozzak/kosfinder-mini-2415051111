import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:kosfinder_mini/main.dart';

void main() {
  testWidgets('Menampilkan 6 data kos, pencarian, dan favorit', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const KosFinderMini());

    // 1. Judul AppBar dan 6 data kos dummy tampil dengan format Rupiah.
    expect(find.text('KosFinder Mini'), findsOneWidget);
    expect(find.text('Kos Melati'), findsOneWidget);
    expect(find.text('Kos Kenanga'), findsOneWidget);
    expect(find.text('Kos Cempaka'), findsOneWidget);
    expect(find.text('Kos Anggrek'), findsOneWidget);
    expect(find.text('Kos Mawar'), findsOneWidget);
    expect(find.text('Kos Teratai'), findsOneWidget);
    expect(find.text('Singaraja • Rp750.000/bulan'), findsOneWidget);

    // 2. Pencarian huruf kecil ("mel") hanya menampilkan Kos Melati.
    await tester.enterText(find.byType(TextField), 'mel');
    await tester.pump();
    expect(find.text('Kos Melati'), findsOneWidget);
    expect(find.text('Kos Kenanga'), findsNothing);

    // 3. Pencarian huruf besar ("MEL") bersifat case-insensitive.
    await tester.enterText(find.byType(TextField), 'MEL');
    await tester.pump();
    expect(find.text('Kos Melati'), findsOneWidget);
    expect(find.text('Kos Kenanga'), findsNothing);

    // 4. Pencarian yang tidak cocok ("xyz") menampilkan empty state.
    await tester.enterText(find.byType(TextField), 'xyz');
    await tester.pump();
    expect(find.text('Kos tidak ditemukan'), findsOneWidget);

    // 5. Kosongkan pencarian lalu uji toggle ikon favorit pada kartu pertama.
    await tester.enterText(find.byType(TextField), '');
    await tester.pump();
    expect(find.byIcon(Icons.favorite_border), findsNWidgets(6));
    expect(find.byIcon(Icons.favorite), findsNothing);

    await tester.tap(find.byIcon(Icons.favorite_border).first);
    await tester.pump();
    expect(find.byIcon(Icons.favorite), findsOneWidget);
    expect(find.byIcon(Icons.favorite_border), findsNWidgets(5));

    await tester.tap(find.byIcon(Icons.favorite).first);
    await tester.pump();
    expect(find.byIcon(Icons.favorite), findsNothing);
    expect(find.byIcon(Icons.favorite_border), findsNWidgets(6));
  });
}
