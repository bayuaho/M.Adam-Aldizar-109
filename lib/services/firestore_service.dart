import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/data_model.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get collection =>
      _firestore.collection('grafik_matriks');

  // CREATE
  Future<void> tambahData(DataModel data) async {
    await collection.add(data.toMap());
  }

  // READ
  Stream<List<DataModel>> getData() {
    return collection.snapshots().map(
      (snapshot) => snapshot.docs
          .map((doc) => DataModel.fromFirestore(doc))
          .toList(),
    );
  }

  // UPDATE
  Future<void> updateData(String id, DataModel data) async {
    await collection.doc(id).update(data.toMap());
  }

  // DELETE
  Future<void> hapusData(String id) async {
    await collection.doc(id).delete();
  }

  // ==========================
  // DASHBOARD
  // ==========================

  Stream<int> totalData() {
    return collection.snapshots().map(
      (snapshot) => snapshot.docs.length,
    );
  }

  Stream<int> totalKategori() {
    return collection.snapshots().map((snapshot) {
      final kategori = <String>{};

      for (final doc in snapshot.docs) {
        final data = doc.data();
        kategori.add(data['kategori'] ?? '');
      }

      return kategori.length;
    });
  }

  Stream<int> dataHariIni() {
    return collection.snapshots().map((snapshot) {
      final sekarang = DateTime.now();

      int jumlah = 0;

      for (final doc in snapshot.docs) {
        final data = doc.data();

        final Timestamp ts = data['tanggal'];
        final tanggal = ts.toDate();

        if (tanggal.year == sekarang.year &&
            tanggal.month == sekarang.month &&
            tanggal.day == sekarang.day) {
          jumlah++;
        }
      }

      return jumlah;
    });
  }
}