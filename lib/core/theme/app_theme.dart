import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const primary = Color(0xFF6366F1); // Indigo
  static const secondary = Color(0xFFEC4899); // Pink
  static const bgLight = Color(0xFFF9FAFB);
  static const bgDark = Color(0xFF020617);
  static const cardLight = Colors.white;
  static const cardDark = Color(0xFF0F172A);
}

ThemeData _baseTheme(Brightness brightness) {
  final isDark = brightness == Brightness.dark;
  final colorScheme = ColorScheme.fromSeed(
    seedColor: AppColors.primary,
    brightness: brightness,
  );

  return ThemeData(
    brightness: brightness,
    useMaterial3: true,
    colorScheme: colorScheme,
    scaffoldBackgroundColor: isDark ? AppColors.bgDark : AppColors.bgLight,
    textTheme: GoogleFonts.interTextTheme().apply(
      bodyColor: isDark ? Colors.white : Colors.black87,
      displayColor: isDark ? Colors.white : Colors.black87,
    ),
    cardTheme: CardTheme(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      color: isDark ? AppColors.cardDark : AppColors.cardLight,
    ),
    appBarTheme: AppBarTheme(
      elevation: 0,
      backgroundColor: Colors.transparent,
      foregroundColor: isDark ? Colors.white : Colors.black87,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(999),
        ),
      ),
    ),
  );
}

class AppTheme {
  static ThemeData light = _baseTheme(Brightness.light);
  static ThemeData dark = _baseTheme(Brightness.dark);
}
