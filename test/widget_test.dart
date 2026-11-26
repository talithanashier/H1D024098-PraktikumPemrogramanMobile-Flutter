import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_mobile1/main.dart';
import 'package:flutter_mobile1/model/login.dart';
import 'package:flutter_mobile1/model/produk.dart';
import 'package:flutter_mobile1/ui/login_page.dart';
import 'package:flutter_mobile1/ui/produk_detail.dart';
import 'package:flutter_mobile1/ui/produk_form.dart';
import 'package:flutter_mobile1/ui/registrasi_page.dart';

void main() {
  testWidgets('MyApp menampilkan LoginPage saat belum ada token',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.byType(LoginPage), findsOneWidget);
    expect(find.text('Login'), findsWidgets);
    expect(find.text('Registrasi'), findsOneWidget);
  });

  testWidgets('Validasi LoginPage saat form kosong',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginPage()));
    await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
    await tester.pump();

    expect(find.text('Email harus diisi'), findsOneWidget);
    expect(find.text('Password harus diisi'), findsOneWidget);
  });

  testWidgets('Validasi RegistrasiPage saat input tidak valid',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: RegistrasiPage()));
    await tester.tap(find.widgetWithText(ElevatedButton, 'Registrasi'));
    await tester.pump();

    expect(find.text('Nama harus diisi minimal 3 karakter'), findsOneWidget);
    expect(find.text('Email harus diisi'), findsOneWidget);
    expect(
        find.text('Password harus diisi minimal 6 karakter'), findsOneWidget);
  });

  testWidgets('ProdukForm menampilkan mode Tambah dan Ubah dengan benar',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: ProdukForm()));
    expect(find.text('Tambah Produk'), findsOneWidget);
    expect(find.text('Simpan'), findsOneWidget);

    final produk = Produk(
      id: 1,
      kodeProduk: 'A001',
      namaProduk: 'Kamera',
      hargaProduk: 5000000,
    );
    await tester.pumpWidget(
        MaterialApp(home: ProdukForm(key: UniqueKey(), produk: produk)));
    expect(find.text('UBAH PRODUK'), findsOneWidget);
    expect(find.text('UBAH'), findsOneWidget);
    expect(find.text('Kamera'), findsOneWidget);
  });

  testWidgets('ProdukDetail menampilkan data produk dan dialog konfirmasi hapus',
      (WidgetTester tester) async {
    final produk = Produk(
      id: 1,
      kodeProduk: 'A001',
      namaProduk: 'Kamera',
      hargaProduk: 5000000,
    );
    await tester.pumpWidget(MaterialApp(home: ProdukDetail(produk: produk)));

    expect(find.text('Kode : A001'), findsOneWidget);
    expect(find.text('Nama : Kamera'), findsOneWidget);
    expect(find.text('Harga : Rp. 5000000'), findsOneWidget);

    await tester.tap(find.text('DELETE'));
    await tester.pumpAndSettle();
    expect(find.text('Yakin ingin menghapus data ini?'), findsOneWidget);
  });

  test('Model Produk dan Login parsing JSON tipe campuran dengan aman', () {
    final produk = Produk.fromJson({
      'id': '1',
      'kode_produk': 'A001',
      'nama_produk': 'Kamera',
      'harga': '5000000',
    });
    expect(produk.id, 1);
    expect(produk.kodeProduk, 'A001');
    expect(produk.namaProduk, 'Kamera');
    expect(produk.hargaProduk, 5000000);

    final login = Login.fromJson({
      'code': 200,
      'status': true,
      'data': {
        'token': 'abc123',
        'user': {'id': '7', 'email': 'admin@admin.com'},
      },
    });
    expect(login.code, 200);
    expect(login.status, true);
    expect(login.token, 'abc123');
    expect(login.userID, 7);
    expect(login.userEmail, 'admin@admin.com');
  });
}
