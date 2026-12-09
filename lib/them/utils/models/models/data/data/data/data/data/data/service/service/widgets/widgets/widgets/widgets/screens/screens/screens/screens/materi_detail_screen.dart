import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/materi.dart';
import '../theme/app_theme.dart';
class MateriDetailScreen extends StatelessWidget {
  final BabMateri bab;
  const MateriDetailScreen({super.key, required this.bab});
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text(bab.judul)), body: SingleChildScrollView(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(bab.judulArab, style: AppTheme.arabic(size: 34)),
      const SizedBox(height: 20),
      ...bab.penjelasan.map((p) => Text(p, style: GoogleFonts.poppins(height: 1.5))),
      const SizedBox(height: 20),
      ...bab.contoh.map((c) => Text('${c.arab} - ${c.terjemahan}', style: AppTheme.arabic(size: 20))),
    ])));
  }
}
