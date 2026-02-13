import 'package:flutter/material.dart';

/// Palette dérivée des maquettes EduPro (EduHome).
/// Cohérence entre Home, Login, Liste enseignants, Profil.
class AppColors {
  AppColors._();

  // --- Primary (boutons, liens, états actifs) ---
  /// Bleu principal (boutons CTA, liens) — maquettes #2196F3 / #2C7CD1
  static const Color primary = Color(0xFF2C7CD1);
  static const Color primaryDark = Color(0xFF1A237E);

  // --- Backgrounds ---
  /// Fond page (liste profs, body) #F7F8FA
  static const Color backgroundPage = Color(0xFFF7F8FA);
  /// Hero / zones légères #E3F2FD
  static const Color backgroundLightBlue = Color(0xFFE3F2FD);
  /// Badges, tags (fond) #E2F0FF
  static const Color backgroundBadge = Color(0xFFE2F0FF);
  /// Champs, search bar #F0F2F5
  static const Color backgroundInput = Color(0xFFF0F2F5);
  static const Color surface = Color(0xFFFFFFFF);

  // --- Text ---
  /// Titres, noms #2D3748
  static const Color textPrimary = Color(0xFF2D3748);
  /// Descriptions, labels secondaires #718096
  static const Color textSecondary = Color(0xFF718096);
  /// Placeholders, texte inactif #9E9E9E
  static const Color textHint = Color(0xFF9E9E9E);
  /// Texte sur fond bleu
  static const Color textOnPrimary = Color(0xFFFFFFFF);

  // --- Semantic ---
  /// Badge vérifié, succès #4CAF50
  static const Color success = Color(0xFF4CAF50);
  /// Fond badge succès (TERMINÉ, SUCCÈS)
  static const Color successLight = Color(0xFFECFDF5);
  /// Annulé / erreur #DC2626
  static const Color error = Color(0xFFDC2626);
  /// Fond badge erreur (ANNULÉ)
  static const Color errorLight = Color(0xFFFEF2F2);
  /// En attente / warning (orange)
  static const Color warning = Color(0xFFEA580C);
  /// Étoiles note #FFC107
  static const Color ratingStar = Color(0xFFFFC107);
  /// Bordures légères
  static const Color border = Color(0xFFE2E8F0);
  /// Ombre légère (opacity appliquée en usage)
  static const Color shadow = Color(0x1A000000);
}
