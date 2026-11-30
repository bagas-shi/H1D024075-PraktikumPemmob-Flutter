import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:belajarflutter/column_widget.dart';
import 'package:belajarflutter/hello_world.dart';
import 'package:belajarflutter/main.dart';
import 'package:belajarflutter/row_widget.dart';
import 'package:belajarflutter/ui/produk_form.dart';
import 'package:belajarflutter/ui/produk_page.dart';

void main() {
  testWidgets('HelloWorld menampilkan judul dan teks Hello World', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: HelloWorld()));
    expect(find.text('Belajar Flutter'), findsOneWidget);
    expect(find.text('Hello World'), findsOneWidget);
  });

  testWidgets('ColumnWidget menampilkan Kolom 1 sampai 4', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: ColumnWidget()));
    expect(find.text('Widget Column'), findsOneWidget);
    expect(find.text('Kolom 1'), findsOneWidget);
    expect(find.text('Kolom 2'), findsOneWidget);
    expect(find.text('Kolom 3'), findsOneWidget);
    expect(find.text('Kolom 4'), findsOneWidget);
  });

  testWidgets('RowWidget menampilkan Row 1 sampai 4', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: RowWidget()));
    expect(find.text('Widget Row'), findsOneWidget);
    expect(find.text('Row 1'), findsOneWidget);
    expect(find.text('Row 2'), findsOneWidget);
    expect(find.text('Row 3'), findsOneWidget);
    expect(find.text('Row 4'), findsOneWidget);
  });

  testWidgets('ProdukForm menavigasi ke ProdukDetail saat Simpan ditekan', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: ProdukForm()));

    await tester.enterText(find.byType(TextField).at(0), 'P001');
    await tester.enterText(find.byType(TextField).at(1), 'Kulkas');
    await tester.enterText(find.byType(TextField).at(2), '30000');

    await tester.tap(find.text('Simpan'));
    await tester.pumpAndSettle();

    expect(find.text('Detail Produk'), findsOneWidget);
    expect(find.text('Kode Produk : P001'), findsOneWidget);
    expect(find.text('Nama Produk : Kulkas'), findsOneWidget);
    expect(find.text('Harga Produk : 30000'), findsOneWidget);
  });

  testWidgets('MyApp menampilkan ProdukPage sebagai halaman utama', (tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.byType(ProdukPage), findsOneWidget);
    expect(find.text('List Data Produk'), findsOneWidget);
    expect(find.text('Kulkas'), findsOneWidget);
    expect(find.text('Playstation'), findsOneWidget);
    expect(find.text('Radio'), findsOneWidget);
  });
}
