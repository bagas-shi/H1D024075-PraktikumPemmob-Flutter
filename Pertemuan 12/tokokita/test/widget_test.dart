import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tokokita/helpers/api_url.dart';
import 'package:tokokita/helpers/user_info.dart';
import 'package:tokokita/main.dart';
import 'package:tokokita/model/produk.dart';
import 'package:tokokita/ui/login_page.dart';
import 'package:tokokita/ui/produk_detail.dart';
import 'package:tokokita/ui/produk_form.dart';
import 'package:tokokita/ui/produk_page.dart';
import 'package:tokokita/ui/registrasi_page.dart';
import 'package:tokokita/widget/success_dialog.dart';
import 'package:tokokita/widget/warning_dialog.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('ApiUrl membentuk endpoint produk dengan benar', () {
    expect(ApiUrl.registrasi, '${ApiUrl.baseUrl}/registrasi');
    expect(ApiUrl.login, '${ApiUrl.baseUrl}/login');
    expect(ApiUrl.updateProduk(5), '${ApiUrl.baseUrl}/produk/5/update');
    expect(ApiUrl.deleteProduk(5), '${ApiUrl.baseUrl}/produk/5');
  });

  test('UserInfo dapat menyimpan, membaca, dan menghapus token', () async {
    await UserInfo().setToken('token-123');
    await UserInfo().setUserID(7);
    expect(await UserInfo().getToken(), 'token-123');
    expect(await UserInfo().getUserID(), 7);

    await UserInfo().logout();
    expect(await UserInfo().getToken(), isNull);
    expect(await UserInfo().getUserID(), isNull);
  });

  testWidgets('MyApp mengarah ke LoginPage jika belum ada token', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.byType(LoginPage), findsOneWidget);
    await tester.tap(find.text('Registrasi'));
    await tester.pumpAndSettle();
    expect(find.byType(RegistrasiPage), findsOneWidget);
  });

  testWidgets('MyApp mengarah ke ProdukPage jika token sudah tersimpan',
      (tester) async {
    SharedPreferences.setMockInitialValues({'token': 'abc'});
    await tester.pumpWidget(const MyApp());
    await tester.pump();
    await tester.pump();

    expect(find.byType(ProdukPage), findsOneWidget);
  });

  testWidgets('ListProduk, ProdukDetail, ProdukForm, dan Dialog tampil benar',
      (tester) async {
    final sample = Produk(
      id: 1,
      kodeProduk: 'A001',
      namaProduk: 'Kamera',
      hargaProduk: 5000000,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ListProduk(list: [sample]),
        ),
      ),
    );

    await tester.tap(find.text('Kamera'));
    await tester.pumpAndSettle();
    expect(find.byType(ProdukDetail), findsOneWidget);

    await tester.tap(find.text('EDIT'));
    await tester.pumpAndSettle();
    expect(find.byType(ProdukForm), findsOneWidget);
    expect(find.text('UBAH PRODUK'), findsOneWidget);
  });

  testWidgets('SuccessDialog dan WarningDialog tampil benar', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Column(
            children: [
              SuccessDialog(description: 'Berhasil', okClick: () {}),
              const WarningDialog(description: 'Gagal'),
            ],
          ),
        ),
      ),
    );
    expect(find.text('SUKSES'), findsOneWidget);
    expect(find.text('GAGAL'), findsOneWidget);
  });
}
