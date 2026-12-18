import 'package:flutter/material.dart';

abstract class AppColors {
  // Brand
  static const Color primary = Color(0xFF673AB7);
  static const Color accent = Color(0xFFB39DDB);
  static const Color gradientStart = Color(0xFF7E4FD0);
  static const Color gradientEnd = Color(0xFF5B2EA6);

  // Surfaces
  static const Color background = Color(0xFF121016);
  static const Color surface = Color(0xFF1C1926);
  static const Color border = Color(0xFF453B66);
  static const Color divider = Color(0xFF342D4C);
  static const Color overLay = Color(0xFF0F081C);

  // Text
  static const Color textPrimary = Color(0xFFF5F2FC);
  static const Color textMuted = Color(0xFFB4AEC4);

  // Status
  static const Color rating = Color(0xFFFFC107);
  static const Color error = Color(0xFFFFB4AB);
  static const Color success = Color(0xFF7DDB9B);

  static const primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [gradientStart, gradientEnd],
  );
}
