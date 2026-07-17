import 'package:flutter/material.dart';

import '../models/data_model.dart';
import '../services/firestore_service.dart';

class EditDataPage extends StatefulWidget {
  final DataModel data;

  const EditDataPage({
    super.key,
    required this.data,
  });

  @override
  State<EditDataPage> createState() => _EditDataPageState();
}

class _EditDataPageState extends State<EditDataPage> {
  late TextEditingController namaController;
  late TextEditingController kategoriController;
  late TextEditingController xController;
  late TextEditingController yController;

  final firestore = FirestoreService();

  bool loading = false;

  @override
  void initState() {
    super.initState();

    namaController =
        TextEditingController(text: widget.data.nama);

    kategoriController =
        TextEditingController(text: widget.data.kategori);

    xController =
        TextEditingController(text: widget.data.nilaiX.toString());

    yController =
        TextEditingController(text: widget.data.nilaiY.toString());
  }

  Future<void> update() async {
    setState(() {
      loading = true;
    });

    final data = DataModel(
      id: widget.data.id,
      nama: namaController.text,
      kategori: kategoriController.text,
      nilaiX: double.parse(xController.text),
      nilaiY: double.parse(yController.text),
      tanggal: widget.data.tanggal,
    );

    await firestore.updateData(widget.data.id, data);

    if (!mounted) return;

    Navigator.pop(context);
  }

  Widget input(
    TextEditingController controller,
    String label, {
    TextInputType type = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        controller: controller,
        keyboardType: type,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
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
        title: const Text("Edit Data"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            input(namaController, "Nama"),
            input(kategoriController, "Kategori"),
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
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: loading ? null : update,
                child: const Text("UPDATE"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}