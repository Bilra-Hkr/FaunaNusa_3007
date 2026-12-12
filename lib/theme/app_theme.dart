import 'package:flutter/material.dart';

/// Warna "Hutan Nusantara" dari desain FaunaNusa.
class AppColors {
  static const primary = Color(0xFF1E4D3B);
  static const primaryDark = Color(0xFF143528);
  static const accent = Color(0xFFE9A23B);
  static const background = Color(0xFFF7F4EE);
  static const textMuted = Color(0xFF5F6B64);
  static const border = Color(0xFFE2DDD2);

  // Mode gelap
  static const darkBackground = Color(0xFF121815);
  static const darkCard = Color(0xFF1C2420);
  static const darkBorder = Color(0xFF2C3631);
}

class AppTheme {
  static const fontFamily = 'Poppins';

  static ThemeData light() => _build(Brightness.light);

  static ThemeData dark() => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final gelap = brightness == Brightness.dark;
    final background = gelap ? AppColors.darkBackground : AppColors.background;
    final card = gelap ? AppColors.darkCard : Colors.white;
    final border = gelap ? AppColors.darkBorder : AppColors.border;

    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: brightness,
      primary: gelap ? const Color(0xFF8FC9A9) : AppColors.primary,
      secondary: AppColors.accent,
      surface: background,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      fontFamily: fontFamily,
      scaffoldBackgroundColor: background,
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        foregroundColor: gelap ? Colors.white : AppColors.primary,
        elevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: card,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: border),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: const TextStyle(
            fontFamily: fontFamily,
            fontWeight: FontWeight.w700,
            fontSize: 16,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: card,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }
}
