import 'package:flutter/material.dart';
import 'hello_world.dart';
import 'column_widget.dart';
import 'row_widget.dart';
import 'ui/produk_form.dart';
import 'ui/produk_page.dart';

class MenuUtama extends StatelessWidget {
  const MenuUtama({Key? key}) : super(key: key);

  Widget _menu(BuildContext context, String judul, Widget halaman) {
    return Card(
      child: ListTile(
        title: Text(judul),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (context) => halaman),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Menu Utama'),
      ),
      body: ListView(
        children: [
          _menu(context, 'Hello World', const HelloWorld()),
          _menu(context, 'Widget Column', const ColumnWidget()),
          _menu(context, 'Widget Row', const RowWidget()),
          _menu(context, 'Form Produk', const ProdukForm()),
          _menu(context, 'List Data Produk', const ProdukPage()),
        ],
      ),
    );
  }
}