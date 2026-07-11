import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const bgDark = Color(0xFF0F1120);
  static const cardDark = Color(0xFF1B1E32);
  static const bgLight = Color(0xFFF5F6FA);
  static const cardLight = Color(0xFFFFFFFF);
  static const primary = Color(0xFF6C63FF);
  static const secondary = Color(0xFF00D9C0);
  static const textPrimary = Color(0xFFF5F6FA);
  static const textSecondary = Color(0xFF9A9CB8);
  static const gradientStart = Color(0xFF6C63FF);
  static const gradientEnd = Color(0xFF3B82F6);
}

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.bgDark,
      primaryColor: AppColors.primary,
      fontFamily: GoogleFonts.poppins().fontFamily,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.bgDark,
        elevation: 0,
        titleTextStyle: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
      ),
      colorScheme: const ColorScheme.dark(primary: AppColors.primary, secondary: AppColors.secondary, surface: AppColors.cardDark),
    );
  }

  static ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.bgLight,
      primaryColor: AppColors.primary,
      fontFamily: GoogleFonts.poppins().fontFamily,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.bgLight,
        elevation: 0,
        titleTextStyle: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.w600, color: const Color(0xFF1B1E32)),
        iconTheme: const IconThemeData(color: Color(0xFF1B1E32)),
      ),
      colorScheme: const ColorScheme.light(primary: AppColors.primary, secondary: AppColors.secondary, surface: AppColors.cardLight),
    );
  }
}