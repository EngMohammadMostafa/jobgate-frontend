import 'package:flutter/material.dart';

/// ألوان تطبيق Job Gate
/// تحتوي على جميع الألوان المستخدمة في التطبيق للحفاظ على هوية بصرية موحدة
class AppColors {
  AppColors._(); // Private constructor to prevent instantiation

  // Primary Colors
  static const Color primary = Color(0xFF0052CC);
  static const Color primaryLight = Color(0xFF4C9AFF);
  static const Color primaryDark = Color(0xFF003D99);

  // Secondary Colors
  static const Color secondary = Color(0xFF172B4D);
  static const Color secondaryLight = Color(0xFF253858);

  // Accent Colors
  static const Color accent = Color(0xFF36B37E);
  static const Color accentLight = Color(0xFF57D9A3);

  // Status Colors
  static const Color success = Color(0xFF36B37E);
  static const Color warning = Color(0xFFFFAB00);
  static const Color error = Color(0xFFFF5630);
  static const Color info = Color(0xFF0065FF);

  // Background Colors
  static const Color backgroundLight = Color(0xFFF4F5F7);
  static const Color backgroundDark = Color(0xFF091E42);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceDark = Color(0xFF1C2A3A);

  // Text Colors
  static const Color textPrimary = Color(0xFF172B4D);
  static const Color textSecondary = Color(0xFF6B778C);
  static const Color textTertiary = Color(0xFF97A0AF);
  static const Color textLight = Color(0xFFFFFFFF);

  // Border & Divider Colors
  static const Color border = Color(0xFFDFE1E6);
  static const Color borderDark = Color(0xFF344563);
  static const Color divider = Color(0xFFEBECF0);

  // Overlay Colors
  static const Color overlay = Color(0x80000000);
  static const Color overlayLight = Color(0x40000000);

  // Gradient Colors
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, primaryLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient accentGradient = LinearGradient(
    colors: [accent, accentLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
