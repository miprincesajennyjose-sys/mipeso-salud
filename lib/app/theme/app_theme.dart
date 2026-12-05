import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData get light => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1976A3),
          primary: const Color(0xFF1976A3),
          secondary: const Color(0xFFF2A65A),
          surface: const Color(0xFFF7FBFC),
        ),
        scaffoldBackgroundColor: const Color(0xFFF7FBFC),
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(),
        ),
        cardTheme: const CardTheme(
          elevation: 1,
          margin: EdgeInsets.all(8),
        ),
      );
}
