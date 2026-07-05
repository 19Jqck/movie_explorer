import 'package:flutter/material.dart';

/// Paleta cinematográfica oscura con acento dorado/ámbar.
class AppColors {
  static const Color background = Color(0xFF0E0B16);
  static const Color surface = Color(0xFF1B1530);
  static const Color surfaceAlt = Color(0xFF241B3D);
  static const Color accent = Color(0xFFFFB703);
  static const Color accentDeep = Color(0xFFFB8500);
  static const Color textPrimary = Color(0xFFF5F3FF);
  static const Color textSecondary = Color(0xFFB4A9D6);
  static const Color star = Color(0xFFFFC93C);

  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF2A1B4A), Color(0xFF0E0B16)],
  );

  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [accent, accentDeep],
  );
}

ThemeData buildAppTheme() {
  final base = ThemeData.dark(useMaterial3: true);
  return base.copyWith(
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: base.colorScheme.copyWith(
      primary: AppColors.accent,
      secondary: AppColors.accentDeep,
      surface: AppColors.surface,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      foregroundColor: AppColors.textPrimary,
    ),
    textTheme: base.textTheme.apply(
      bodyColor: AppColors.textPrimary,
      displayColor: AppColors.textPrimary,
    ),
  );
}
