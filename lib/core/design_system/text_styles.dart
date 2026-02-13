import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'colors.dart';

/// Hiérarchie typographique des maquettes.
/// Police: sans-serif moderne (Inter pour cohérence).
class AppTextStyles {
  AppTextStyles._();

  static TextStyle get _base => GoogleFonts.inter();

  // --- Headlines ---
  /// Hero, titre principal (ex: "Trouvez l'enseignant...")
  static TextStyle headline1(BuildContext context) => _base.copyWith(
        fontSize: 32,
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
        height: 1.2,
      );

  /// Titres de section (ex: "Profs de Maths à Paris", "Explorez les Catégories")
  static TextStyle headline2(BuildContext context) => _base.copyWith(
        fontSize: 24,
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
        height: 1.25,
      );

  /// Sous-titres (ex: "Bon retour", nom enseignant)
  static TextStyle headline3(BuildContext context) => _base.copyWith(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
        height: 1.3,
      );

  /// Titres de carte / bloc
  static TextStyle title(BuildContext context) => _base.copyWith(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
        height: 1.35,
      );

  /// Labels, sous-titres de liste
  static TextStyle subtitle(BuildContext context) => _base.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: AppColors.textSecondary,
        height: 1.4,
      );

  // --- Body ---
  static TextStyle bodyLarge(BuildContext context) => _base.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: AppColors.textPrimary,
        height: 1.5,
      );

  static TextStyle bodyMedium(BuildContext context) => _base.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: AppColors.textSecondary,
        height: 1.5,
      );

  static TextStyle bodySmall(BuildContext context) => _base.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: AppColors.textSecondary,
        height: 1.4,
      );

  // --- UI ---
  static TextStyle button(BuildContext context) => _base.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: AppColors.textOnPrimary,
        height: 1.25,
      );

  static TextStyle label(BuildContext context) => _base.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: AppColors.textSecondary,
        height: 1.3,
      );

  /// Labels uppercase (ex: MATIÈRE, NIVEAU)
  static TextStyle labelUppercase(BuildContext context) => _base.copyWith(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        color: AppColors.textSecondary,
        height: 1.3,
        letterSpacing: 0.5,
      );

  static TextStyle link(BuildContext context) => _base.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: AppColors.primary,
        height: 1.4,
      );

  static TextStyle caption(BuildContext context) => _base.copyWith(
        fontSize: 11,
        fontWeight: FontWeight.w400,
        color: AppColors.textHint,
        height: 1.3,
      );
}
