import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/materi.dart';
import '../theme/app_theme.dart';
class MateriCard extends StatelessWidget {
  final BabMateri bab;
  final VoidCallback onTap;
  const MateriCard({super.key, required this.bab, required this.onTap});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(onTap: onTap, child: Container(
      margin: const EdgeInsets.only(bottom: 14), padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: AppColors.putih, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.biruPastel)),
      child: ListTile(title: Text(bab.judul), subtitle: Text(bab.judulArab, style: AppTheme.arabic(size: 18)), trailing: const Icon(Icons.chevron_right)),
    ));
  }
}
