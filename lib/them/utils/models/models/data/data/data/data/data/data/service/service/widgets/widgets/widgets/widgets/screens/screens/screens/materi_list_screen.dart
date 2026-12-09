import 'package:flutter/material.dart';
import '../models/materi.dart';
import '../data/materi_repository.dart';
import '../widgets/materi_card.dart';
import 'materi_detail_screen.dart';
class MateriListScreen extends StatelessWidget {
  final KategoriMateri kategori;
  const MateriListScreen({super.key, required this.kategori});
  @override
  Widget build(BuildContext context) {
    final list = MateriRepository.byKategori(kategori);
    return Scaffold(appBar: AppBar(title: Text(MateriRepository.kategoriLabel(kategori))), body: ListView(padding: const EdgeInsets.all(20), children: list.map((b) => MateriCard(bab: b, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => MateriDetailScreen(bab: b))))).toList()));
  }
}
