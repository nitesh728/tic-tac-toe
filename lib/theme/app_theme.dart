
import 'package:flutter/material.dart';

class AppTheme {
  static const background = Color(0xFF101322);
  static const surface = Color(0xFF1B2035);
  static const primary = Color(0xFF8B7CFF);
  static const cyan = Color(0xFF36D9E8);
  static const pink = Color(0xFFFF6B9D);

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: background,
      colorScheme: const ColorScheme.dark(
        primary: primary,
        secondary: cyan,
        surface: surface,
      ),
      useMaterial3: true,
      fontFamily: 'Roboto',
    );
  }
}
