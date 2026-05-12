import 'package:flutter/material.dart';
import 'package:flutter_p8/pertemuan/pertemuan3/pertemuan3Detail.dart';

class ProdukForm extends StatefulWidget {
  const ProdukForm({super.key});

  @override
  State<ProdukForm> createState() => _ProdukFormState();
}

class _ProdukFormState extends State<ProdukForm> {
  final _kodeProdukController = TextEditingController();
  final _namaProdukController = TextEditingController();
  final _hargaProdukController = TextEditingController();

  @override
  void dispose() {
    _kodeProdukController.dispose();
    _namaProdukController.dispose();
    _hargaProdukController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 106, 110, 50),
        title: const Text(
          'Form Produk',
          style: TextStyle(
            color: Color.fromARGB(255, 255, 255, 255),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              _buildTextFieldKodeProduk(),
              const SizedBox(height: 16),
              _buildTextFieldNamaProduk(),
              const SizedBox(height: 16),
              _buildTextFieldHargaProduk(),
              const SizedBox(height: 24),
              _buildButtonSimpan(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextFieldKodeProduk() {
    return TextField(
      controller: _kodeProdukController,
      decoration: InputDecoration(
        labelText: 'Kode Produk',
        prefixIcon: const Icon(Icons.qr_code_2),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
      ),
    );
  }

  Widget _buildTextFieldNamaProduk() {
    return TextField(
      controller: _namaProdukController,
      decoration: InputDecoration(
        labelText: 'Nama Produk',
        prefixIcon: const Icon(Icons.shopping_bag),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
      ),
    );
  }

  Widget _buildTextFieldHargaProduk() {
    return TextField(
      controller: _hargaProdukController,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: 'Harga Produk',
        prefixIcon: const Icon(Icons.attach_money),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
      ),
    );
  }

  Widget _buildButtonSimpan() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: _simpanProduk,
        icon: const Icon(Icons.save),
        label: const Text('Simpan'),
        style: ElevatedButton.styleFrom(
          backgroundColor: Color.fromARGB(255, 106, 110, 50),
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
    );
  }

  void _simpanProduk() {
    try {
      final kodeProduk = _kodeProdukController.text.trim();
      final namaProduk = _namaProdukController.text.trim();
      final harga = int.parse(_hargaProdukController.text.trim());

      if (kodeProduk.isEmpty || namaProduk.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Semua field harus diisi!'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => ProdukDetail(
            kodeProduk: kodeProduk,
            namaProduk: namaProduk,
            harga: harga,
          ),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Harga harus berupa angka!'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
}
