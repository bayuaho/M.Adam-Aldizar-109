import 'package:cloud_firestore/cloud_firestore.dart';

class DataModel {
  final String id;
  final String nama;
  final String kategori;
  final double nilaiX;
  final double nilaiY;
  final DateTime tanggal;

  DataModel({
    required this.id,
    required this.nama,
    required this.kategori,
    required this.nilaiX,
    required this.nilaiY,
    required this.tanggal,
  });

  factory DataModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;

    return DataModel(
      id: doc.id,
      nama: data['nama'] ?? '',
      kategori: data['kategori'] ?? '',
      nilaiX: (data['nilaiX'] ?? 0).toDouble(),
      nilaiY: (data['nilaiY'] ?? 0).toDouble(),
      tanggal: (data['tanggal'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'nama': nama,
      'kategori': kategori,
      'nilaiX': nilaiX,
      'nilaiY': nilaiY,
      'tanggal': Timestamp.fromDate(tanggal),
    };
  }
}