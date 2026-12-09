import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color biruPastel   = Color(0xFFAEC6E8);
  static const Color biruLembut   = Color(0xFFD6E4F5);
  static const Color putih        = Color(0xFFFFFFFF);
  static const Color cream        = Color(0xFFFDF6E3);
  static const Color pinkPastel   = Color(0xFFF7C8D8);
  static const Color pinkLembut   = Color(0xFFFBE3EB);
  static const Color emasLembut   = Color(0xFFE9D8A6);
  static const Color teksUtama    = Color(0xFF3A3A5A);
  static const Color teksSekunder = Color(0xFF6B6B8A);
  static const Color levelDasar    = biruLembut;
  static const Color levelMenengah = pinkLembut;
  static const Color levelLanjut   = cream;
}

class AppTheme {
  static ThemeData get light {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.cream,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.biruPastel,
        brightness: Brightness.light,
        surface: AppColors.putih,
      ),
    );
    return base.copyWith(
      textTheme: GoogleFonts.poppinsTextTheme(base.textTheme).apply(
        bodyColor: AppColors.teksUtama,
        displayColor: AppColors.teksUtama,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.poppins(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: AppColors.teksUtama,
        ),
        iconTheme: const IconThemeData(color: AppColors.teksUtama),
      ),
    );
  }
  static TextStyle arabic({
    double size = 22,
    FontWeight weight = FontWeight.w400,
    Color color = AppColors.teksUtama,
  }) {
    return GoogleFonts.amiri(
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: 1.8,
    );
  }
}
