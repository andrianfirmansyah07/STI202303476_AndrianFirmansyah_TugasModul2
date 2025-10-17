import 'package:flutter/material.dart';
import 'produk_detail.dart';

class ProdukForm extends StatefulWidget {
  const ProdukForm({Key? key}) : super(key: key);

  @override
  _ProdukFormState createState() => _ProdukFormState();
}

class _ProdukFormState extends State<ProdukForm> {
  final _kodeProdukController = TextEditingController();
  final _namaProdukController = TextEditingController();
  final _hargaProdukController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Produk')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _inputField('Kode Produk', _kodeProdukController),
            const SizedBox(height: 12),
            _inputField('Nama Produk', _namaProdukController),
            const SizedBox(height: 12),
            _inputField('Harga Produk', _hargaProdukController,
                keyboardType: TextInputType.number),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              icon: const Icon(Icons.save_alt),
              label: const Text('Simpan Produk'),
              onPressed: _simpanProduk,
            ),
          ],
        ),
      ),
    );
  }

  Widget _inputField(String label, TextEditingController controller,
      {TextInputType? keyboardType}) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        prefixIcon: const Icon(Icons.edit),
      ),
    );
  }

  void _simpanProduk() {
    final kode = _kodeProdukController.text.trim();
    final nama = _namaProdukController.text.trim();
    final harga = int.tryParse(_hargaProdukController.text.trim()) ?? 0;

    if (kode.isEmpty || nama.isEmpty || harga <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text("Isi semua field dengan benar!"),
        backgroundColor: Colors.redAccent,
      ));
      return;
    }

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
  }
}
