import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tokokita/main.dart';
import 'package:tokokita/model/login.dart';
import 'package:tokokita/model/produk.dart';
import 'package:tokokita/model/registrasi.dart';
import 'package:tokokita/ui/login_page.dart';
import 'package:tokokita/ui/produk_detail.dart';
import 'package:tokokita/ui/produk_form.dart';
import 'package:tokokita/ui/registrasi_page.dart';

void main() {
  test('Model fromJson memetakan JSON dengan benar', () {
    final login = Login.fromJson({
      'code': 200,
      'status': true,
      'data': {
        'token': 'abc',
        'user': {'id': 1, 'email': 'admin@admin.com'},
      },
    });
    expect(login.code, 200);
    expect(login.token, 'abc');
    expect(login.userID, 1);
    expect(login.userEmail, 'admin@admin.com');

    final reg = Registrasi.fromJson({
      'code': 200,
      'status': true,
      'data': 'Registrasi Berhasil',
    });
    expect(reg.data, 'Registrasi Berhasil');

    final produk = Produk.fromJson({
      'id': 1,
      'kode_produk': 'A001',
      'nama_produk': 'Kamera',
      'harga': 5000000,
    });
    expect(produk.kodeProduk, 'A001');
    expect(produk.hargaProduk, 5000000);
  });

  testWidgets('ProdukPage menampilkan daftar dan membuka ProdukDetail & ProdukForm',
      (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('List Produk'), findsOneWidget);
    expect(find.text('Kamera'), findsOneWidget);
    expect(find.text('Kulkas'), findsOneWidget);
    expect(find.text('Mesin Cuci'), findsOneWidget);

    await tester.tap(find.text('Kamera'));
    await tester.pumpAndSettle();

    expect(find.byType(ProdukDetail), findsOneWidget);
    expect(find.text('Kode : A001'), findsOneWidget);

    await tester.tap(find.text('EDIT'));
    await tester.pumpAndSettle();

    expect(find.byType(ProdukForm), findsOneWidget);
    expect(find.text('UBAH PRODUK'), findsOneWidget);
    expect(find.text('UBAH'), findsOneWidget);
  });

  testWidgets('LoginPage dapat menavigasi ke RegistrasiPage', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginPage()));

    await tester.tap(find.text('Registrasi'));
    await tester.pumpAndSettle();

    expect(find.byType(RegistrasiPage), findsOneWidget);
    expect(find.text('Konfirmasi Password'), findsOneWidget);
  });
}
