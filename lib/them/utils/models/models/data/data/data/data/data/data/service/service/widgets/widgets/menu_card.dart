import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
class MenuCard extends StatelessWidget {
  final String title, arabicTitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  const MenuCard({super.key, required this.title, required this.arabicTitle, required this.icon, required this.color, required this.onTap});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(onTap: onTap, child: Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(22)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(icon, size: 30, color: AppColors.teksUtama),
        const Spacer(),
        Text(arabicTitle, style: AppTheme.arabic(size: 22, weight: FontWeight.w700)),
        Text(title, style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.teksUtama)),
      ]),
    ));
  }
}
