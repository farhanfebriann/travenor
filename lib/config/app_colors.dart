import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static bool isDark = false;

  static const Color primary = Color(0xFF1B4FE4);
  static const Color primaryLight = Color(0xFF4A74F0);
  static const Color primaryDark = Color(0xFF1239B0);

  static Color get background => isDark ? const Color(0xFF1A1A2E) : const Color(0xFFF8F9FD);
  static Color get surface => isDark ? const Color(0xFF16213E) : const Color(0xFFFFFFFF);
  static Color get cardBackground => isDark ? const Color(0xFF1F2944) : const Color(0xFFFFFFFF);

  static Color get textPrimary => isDark ? const Color(0xFFF9FAFB) : const Color(0xFF1A1A2E);
  static Color get textSecondary => isDark ? const Color(0xFFD1D5DB) : const Color(0xFF6B7280);
  static Color get textHint => isDark ? const Color(0xFF9CA3AF) : const Color(0xFFB0B5C3);
  static const Color textWhite = Color(0xFFFFFFFF);

  static Color get divider => isDark ? const Color(0xFF2D3748) : const Color(0xFFEEEFF3);
  static Color get inputBorder => isDark ? const Color(0xFF374151) : const Color(0xFFE5E7EB);
  static Color get inputFill => isDark ? const Color(0xFF1F2944) : const Color(0xFFF9FAFB);

  static const Color star = Color(0xFFFFC107);
  static const Color success = Color(0xFF22C55E);
  static const Color error = Color(0xFFEF4444);
  static const Color warning = Color(0xFFF59E0B);

  static const Color shadow = Color(0x1A1B4FE4);
  static Color get cardShadow => isDark ? const Color(0x1A000000) : const Color(0x0D000000);

  static Color get tagBlue => isDark ? const Color(0xFF1E3A8A) : const Color(0xFFEFF3FE);
  static Color get tagBlueBorder => isDark ? const Color(0xFF2563EB) : const Color(0xFFBFCFFF);

  static const Color activeGreen = Color(0xFF22C55E);
  static const Color inactiveGrey = Color(0xFFD1D5DB);
}
