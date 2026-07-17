import 'package:flutter/material.dart';

import '../models/data_model.dart';
import '../services/firestore_service.dart';

class AddDataPage extends StatefulWidget {
  const AddDataPage({super.key});

  @override
  State<AddDataPage> createState() => _AddDataPageState();
}

class _AddDataPageState extends State<AddDataPage> {
  final namaController = TextEditingController();
  final kategoriController = TextEditingController();
  final xController = TextEditingController();
  final yController = TextEditingController();

  final firestore = FirestoreService();

  bool isLoading = false;

  Future<void> simpanData() async {
    if (namaController.text.isEmpty ||
        kategoriController.text.isEmpty ||
        xController.text.isEmpty ||
        yController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Semua data harus diisi"),
        ),
      );
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      final data = DataModel(
        id: "",
        nama: namaController.text,
        kategori: kategoriController.text,
        nilaiX: double.parse(xController.text),
        nilaiY: double.parse(yController.text),
        tanggal: DateTime.now(),
      );

      await firestore.tambahData(data);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Data berhasil disimpan"),
        ),
      );

      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
        ),
      );
    }

    setState(() {
      isLoading = false;
    });
  }

  Widget input(TextEditingController c, String label,
      {TextInputType type = TextInputType.text}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        controller: c,
        keyboardType: type,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    namaController.dispose();
    kategoriController.dispose();
    xController.dispose();
    yController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tambah Data"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            input(
              namaController,
              "Nama Data",
            ),
            input(
              kategoriController,
              "Kategori",
            ),
            input(
              xController,
              "Nilai X",
              type: TextInputType.number,
            ),
            input(
              yController,
              "Nilai Y",
              type: TextInputType.number,
            ),
            const SizedBox(height: 25),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.save),
                label: isLoading
                    ? const CircularProgressIndicator()
                    : const Text("SIMPAN"),
                onPressed: isLoading ? null : simpanData,
              ),
            )
          ],
        ),
      ),
    );
  }
}