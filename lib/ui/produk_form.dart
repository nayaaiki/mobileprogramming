import 'package:flutter/material.dart';
import 'package:flutter_application_1/ui/produk_detail.dart';

class Produkform extends StatefulWidget {
  @override
  _Produkformstate createState() => _Produkformstate();
}

class _Produkformstate extends State<Produkform> {
  // Controller untuk ambil input
  final TextEditingController kodeController = TextEditingController();
  final TextEditingController namaController = TextEditingController();
  final TextEditingController hargaController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Form Produk'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            TextField(
              controller: kodeController,
              decoration: InputDecoration(labelText: "Kode Produk"),
            ),
            TextField(
              controller: namaController,
              decoration: InputDecoration(labelText: "Nama Produk"),
            ),
            TextField(
              controller: hargaController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Harga Produk"),
            ),
            ElevatedButton(
              child: Text('Simpan'),
              onPressed: () {
                // ambil data dari input
                String kode = kodeController.text;
                String nama = namaController.text;
                int harga = int.tryParse(hargaController.text) ?? 0;

                // pindah ke halaman detail
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProdukDetail(
                      kodeProduk: kode,
                      namaProduk: nama,
                      harga: harga,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}