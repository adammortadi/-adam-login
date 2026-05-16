import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color bg = Color(0xFFF1F5F9); // var(--color-bg) - roughly slate-100
  static const Color bg2 = Color(0xFFE2E8F0); // var(--color-bg-2) - roughly slate-200
  static const Color border = Color(0xFFCBD5E1); // var(--color-border)
  static const Color surface = Colors.white; // var(--color-surface)
  static const Color textPrimary = Color(0xFF0F172A); // var(--color-text-primary) - slate-900
  
  static const LinearGradient blurGradient = LinearGradient(
    colors: [
      Color(0x4DCE91FF), // purple-300/30
      Color(0x4D93C5FD), // blue-300/30
      Color(0x4DF9A8D4), // pink-300/30
    ],
  );
}

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.bg,
      textTheme: GoogleFonts.outfitTextTheme().apply(
        bodyColor: AppColors.textPrimary,
        displayColor: AppColors.textPrimary,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.border, width: 2),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.border, width: 2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.textPrimary, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
    );
  }
}
