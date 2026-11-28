import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:kosfinder_mini/main.dart';

void main() {
  testWidgets('Skenario lengkap KosFinder Mini berjalan tanpa crash', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const KosFinderMini());

    // 1. Aplikasi dibuka: 6 data kos terlihat dalam Card dengan format Rupiah.
    expect(find.text('KosFinder Mini'), findsOneWidget);
    expect(find.byType(Card), findsNWidgets(6));
    expect(find.text('Kos Melati'), findsOneWidget);
    expect(find.text('Kos Kenanga'), findsOneWidget);
    expect(find.text('Kos Cempaka'), findsOneWidget);
    expect(find.text('Kos Anggrek'), findsOneWidget);
    expect(find.text('Kos Mawar'), findsOneWidget);
    expect(find.text('Kos Teratai'), findsOneWidget);
    expect(find.text('Singaraja • Rp750.000/bulan'), findsOneWidget);

    // 2. Pencarian "mel": hanya Kos Melati muncul.
    await tester.enterText(find.byType(TextField), 'mel');
    await tester.pump();
    expect(find.byType(Card), findsOneWidget);
    expect(find.text('Kos Melati'), findsOneWidget);

    // 3. Pencarian "MEL": hasil sama dengan pencarian "mel" (case-insensitive).
    await tester.enterText(find.byType(TextField), 'MEL');
    await tester.pump();
    expect(find.byType(Card), findsOneWidget);
    expect(find.text('Kos Melati'), findsOneWidget);

    // 4. Pencarian "xyz": muncul pesan "Kos tidak ditemukan".
    await tester.enterText(find.byType(TextField), 'xyz');
    await tester.pump();
    expect(find.byType(Card), findsNothing);
    expect(find.text('Kos tidak ditemukan'), findsOneWidget);

    // 5. Kosongkan pencarian, lalu tombol favorit diklik dua kali: aktif -> tidak aktif.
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

    // 6. Pastikan seluruh interaksi selesai tanpa exception/crash.
    expect(tester.takeException(), isNull);
  });
}
