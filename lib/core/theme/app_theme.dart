import 'package:flutter/material.dart';

class AppTheme {
  static const primaryGreen = Color(0xFF2E7D32);
  static const warningYellow = Color(0xFFFFC107);
  static const dangerRed = Color(0xFFD32F2F);

  static ThemeData get lightTheme => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: primaryGreen),
        cardTheme: CardTheme(
          elevation: 3,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        ),
      );

  static ThemeData get darkTheme => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(seedColor: primaryGreen, brightness: Brightness.dark),
      );
}
