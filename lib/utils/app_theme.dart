import 'package:flutter/material.dart';

class AppConstants {
  AppConstants._();

  static const String appName = 'Employee Directory';
  static const String apiUrl =
      'https://dummy.restapiexample.com/api/v1/employees';
}

class AppTheme {
  AppTheme._();

  static const Color primary = Color(0xFF1A1A2E);
  static const Color accent = Color(0xFF16213E);
  static const Color highlight = Color(0xFF0F3460);
  static const Color gold = Color(0xFFE94560);
  static const Color cardBg = Color(0xFF16213E);
  static const Color textPrimary = Color(0xFFEEEEEE);
  static const Color textSecondary = Color(0xFFAAAAAA);

  static ThemeData get theme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: primary,
      colorScheme: ColorScheme.dark(primary: gold),
      appBarTheme: AppBarTheme(backgroundColor: accent),
      textTheme: TextTheme(
        headlineLarge: TextStyle(
          color: textPrimary,
          fontSize: 32,
          fontWeight: FontWeight.bold,
        ),
        headlineMedium: TextStyle(
          color: textPrimary,
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
        bodyLarge: TextStyle(color: textPrimary, fontSize: 16),
        bodyMedium: TextStyle(color: textSecondary, fontSize: 14),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: gold,
          foregroundColor: textPrimary,
        ),
      ),
    );
  }
}

String formatSalary(int salary) {
  return '\$${salary.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}';
}
