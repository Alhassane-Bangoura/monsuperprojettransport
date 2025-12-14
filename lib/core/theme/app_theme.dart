import 'package:flutter/material.dart';

class AppTheme {
  static const Color primaryRoyalBlue = Color(0xFF1A73E8);
  static const Color secondaryWhite = Color(0xFFFFFFFF);
  static const Color accentGreen = Color(0xFF2ECC71);
  static const Color textDarkGray = Color(0xFF2C2C2C);
  static const Color lightBlue = Color(0xFFE8F0FE);
  
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryRoyalBlue,
        brightness: Brightness.light,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: primaryRoyalBlue,
        foregroundColor: secondaryWhite,
        elevation: 0,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryRoyalBlue,
          foregroundColor: secondaryWhite,
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: primaryRoyalBlue, width: 2),
        ),
      ),
      textTheme: const TextTheme(
        bodyLarge: TextStyle(color: textDarkGray),
        bodyMedium: TextStyle(color: textDarkGray),
        titleLarge: TextStyle(color: textDarkGray),
        titleMedium: TextStyle(color: textDarkGray),
      ),
    );
  }
}