import 'package:flutter/material.dart';

class AppColors {
  static const bg = Color(0xFFF4FBF8);
  static const ink = Color(0xFF0F2A24);
  static const muted = Color(0xFF6F8F87);
  static const mint = Color(0xFF3DDC97);
  static const mintSoft = Color(0xFFE6F8F0);
  static const mintTint = Color(0xFFE3F5EC);
  static const line = Color(0xFFDCEFE6);
  static const green = Color(0xFF0F7A57);
}

ThemeData buildTheme() {
  return ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.bg,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.mint,
      surface: AppColors.bg,
    ),
  );
}

BoxDecoration cardDecoration({double radius = 24, Color color = Colors.white}) {
  return BoxDecoration(
    color: color,
    borderRadius: BorderRadius.circular(radius),
    border: Border.all(color: AppColors.line),
  );
}

BoxDecoration darkCardDecoration({double radius = 26}) {
  return BoxDecoration(
    color: AppColors.ink,
    borderRadius: BorderRadius.circular(radius),
    boxShadow: [
      BoxShadow(
        color: AppColors.ink.withValues(alpha: 0.22),
        blurRadius: 34,
        offset: const Offset(0, 16),
      ),
    ],
  );
}
