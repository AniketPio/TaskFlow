import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF17F6B55),
    ),
    scaffoldBackgroundColor: const Color(0xFF17F6B55),
  );
}
