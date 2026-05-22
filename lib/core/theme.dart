import 'package:flutter/material.dart';

class MedievalTheme {
  // Cores principais
  static const Color greenDark = Color(0xFF1B2E1E); 
  static const Color greenLight = Color(0xFF3B5E3C); 
  static const Color goldAccent = Color(0xFFD4AF37);
  static const Color glassBackground = Color(0x33000000);

  static ThemeData get themeData {
    return ThemeData(
      scaffoldBackgroundColor: greenDark,
      primaryColor: greenLight,
      colorScheme: ColorScheme.fromSeed(
        seedColor: greenLight,
        secondary: goldAccent,
      ),
      textTheme: const TextTheme(
        headlineMedium: TextStyle(
          fontFamily: 'Cinzel', 
          fontWeight: FontWeight.bold,
          color: goldAccent,
          fontSize: 28,
        ),
      ),
    );
  }
}