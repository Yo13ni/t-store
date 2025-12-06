// lib/constants/colors.dart
import 'package:flutter/material.dart';

class TColors {
  TColors._();

  // App Basic Colors
  static const Color primary = Color(0xFF4B68FF);
  static const Color secondary = Color(0xFFFFE24B);
  static const Color accent = Color(0xFFb0c7ff);

  // Text Colors
  static const Color textPrimary = Color(0xFF333333);
  static const Color textSecondary = Color(0xFF6C757D);
  static const Color textWhite = Colors.white;

  // Background Colors
  static const Color light = Color(0xFFF6F6F6);
  static const Color dark = Color(0xFF272727);
  static const Color primaryBackground = Color(0xFFF3F5FF);

  // Background Container Colors
  static const Color lightContainer = Color(0xFFF6F6F6);
  static Color darkContainer = Colors.white.withOpacity(0.1);

  // Button Colors
  static const Color buttonPrimary = Color(0xFF4B68FF);
  static const Color buttonSecondary = Color(0xFF6C757D);
  static const Color buttonDisabled = Color(0xFFC4C4C4);

  // Border Colors
  static const Color borderPrimary = Color(0xFFD9D9D9);
  static const Color borderSecondary = Color(0xFFE6E6E6);

  // Error and Validation Colors
  static const Color error = Color(0xFFD32F2F);
  static const Color success = Color(0xFF388E3C);
  static const Color warning = Color(0xFFF57C00);
  static const Color info = Color(0xFF1976D2);

  // Neutral Shades
  static const Color black = Color(0xFF232323);
  static const Color darkerGrey = Color(0xFF4F4F4F);
  static const Color darkGrey = Color(0xFF939393);
  static const Color grey = Color(0xFFE0E0E0);
  static const Color softGrey = Color(0xFFF4F4F4);
  static const Color lightGrey = Color(0xFFF9F9F9);
  static const Color white = Color(0xFFFFFFFF);

  // Gradient Colors
  static Gradient primaryGradient = const LinearGradient(
    colors: [Color(0xFF4B68FF), Color(0xFF4B68FF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static Gradient secondaryGradient = const LinearGradient(
    colors: [Color(0xFFFFE24B), Color(0xFFFFD700)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static Gradient darkGradient = const LinearGradient(
    colors: [Color(0xFF272727), Color(0xFF1A1A1A)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static Gradient lightGradient = const LinearGradient(
    colors: [Color(0xFFFFFFFF), Color(0xFFF6F6F6)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  // Social Media Colors
  static const Color facebook = Color(0xFF1877F2);
  static const Color google = Color(0xFFDD4B39);
  static const Color twitter = Color(0xFF1DA1F2);
  static const Color linkedin = Color(0xFF0A66C2);

  // Status Colors
  static const Color pending = Color(0xFFFFA000);
  static const Color approved = Color(0xFF4CAF50);
  static const Color rejected = Color(0xFFF44336);
  static const Color processing = Color(0xFF2196F3);

  // Category Colors
  static const Color food = Color(0xFFFF9800);
  static const Color travel = Color(0xFF2196F3);
  static const Color shopping = Color(0xFF9C27B0);
  static const Color entertainment = Color(0xFF4CAF50);
  static const Color health = Color(0xFFF44336);
  static const Color education = Color(0xFF673AB7);
}