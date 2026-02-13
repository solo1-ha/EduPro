import 'package:flutter/material.dart';
import '../design_system/theme.dart' as ds;
import '../design_system/colors.dart';

/// Point d'entrée thème : utilise le design system des maquettes.
class AppTheme {
  static ThemeData get lightTheme => ds.AppTheme.lightTheme;

  static ThemeData get darkTheme {
    return ds.AppTheme.lightTheme.copyWith(
      colorScheme: ColorScheme.dark(
        primary: AppColors.primary,
        onPrimary: AppColors.textOnPrimary,
        surface: const Color(0xFF1E1E2E),
        onSurface: Colors.white,
      ),
      scaffoldBackgroundColor: const Color(0xFF1E1E2E),
    );
  }
}
