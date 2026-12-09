import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../utils/greeting.dart';
class GreetingHeader extends StatelessWidget {
  const GreetingHeader({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(gradient: const LinearGradient(colors: [AppColors.biruLembut, AppColors.pinkLembut]), borderRadius: BorderRadius.circular(24)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(sapaanSesuaiWaktu(), style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.teksUtama)),
        const SizedBox(height: 6),
        Text(subSapaan(), style: GoogleFonts.poppins(fontSize: 13, color: AppColors.teksSekunder)),
        const SizedBox(height: 14),
        Text('أَهْلًا وَسَهْلًا', style: AppTheme.arabic(size: 26)),
      ]),
    );
  }
}
