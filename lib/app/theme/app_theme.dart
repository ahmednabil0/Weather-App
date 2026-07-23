import 'package:flutter/material.dart';

class AppTheme {
  static const Color primary = Color(0xFF0057FF);
  static const Color onPrimary = Colors.white;
  static const Color background = Color(0xFFF7FAFF);
  static const Color surface = Colors.white;
  static const Color error = Color(0xFFB00020);

  static final ThemeData theme = ThemeData(
    useMaterial3: true,
    colorScheme: const ColorScheme(
      brightness: Brightness.light,
      primary: primary,
      onPrimary: onPrimary,
      secondary: Color(0xFF6C63FF),
      onSecondary: Colors.white,
      error: error,
      onError: Colors.white,
      surface: surface,
      onSurface: Colors.black,
    ),
    scaffoldBackgroundColor: background,
    appBarTheme: const AppBarTheme(
      surfaceTintColor: primary,
      backgroundColor: primary,
      foregroundColor: onPrimary,
      elevation: 0,
    ),
    inputDecorationTheme: const InputDecorationTheme(
      filled: true,
      fillColor: Color(0xFFFFFFFF),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(16)),
        borderSide: BorderSide.none,
      ),
    ),
    cardTheme: const CardThemeData(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(16)),
      ),
    ),
  );
}
