import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();

  // Insightly — Midnight Teal Palette
  static const Color primary = Color(0xFF0D7377);       // Deep teal
  static const Color secondary = Color(0xFFFDCB6E);     // Warm gold
  static const Color accent = Color(0xFF00B894);         // Mint green
  static const Color surface = Color(0xFFF5F6FA);        // Cool gray
  static const Color cardBg = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF2D3436);
  static const Color textSecondary = Color(0xFF8395A7);
  static const Color divider = Color(0xFFE8EAED);

  static const List<Color> chartColors = [
    Color(0xFF0D7377),
    Color(0xFFFDCB6E),
    Color(0xFF00B894),
    Color(0xFF6C5CE7),
    Color(0xFFE17055),
    Color(0xFF74B9FF),
  ];

  static BoxShadow get cardShadow => BoxShadow(
    color: const Color(0xFF2D3436).withOpacity(0.06),
    blurRadius: 12,
    offset: const Offset(0, 3),
  );

  static ThemeData get lightTheme {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: primary, surface: surface),
    );
    return base.copyWith(
      scaffoldBackgroundColor: surface,
      appBarTheme: const AppBarTheme(
        backgroundColor: primary,
        foregroundColor: Colors.white,
        elevation: 0,
        titleTextStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: Colors.white),
      ),
      cardTheme: CardTheme(
        elevation: 0,
        color: cardBg,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: const BorderSide(color: divider)),
        margin: EdgeInsets.zero,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }
}
