import 'package:flutter/material.dart';

/// Espacements cohérents (maquettes).
/// Utiliser pour padding / margin pour éviter les incohérences.
class AppSpacing {
  AppSpacing._();

  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;
  static const double section = 48;

  static const EdgeInsets paddingXs = EdgeInsets.all(xs);
  static const EdgeInsets paddingSm = EdgeInsets.all(sm);
  static const EdgeInsets paddingMd = EdgeInsets.all(md);
  static const EdgeInsets paddingLg = EdgeInsets.all(lg);
  static const EdgeInsets paddingXl = EdgeInsets.all(xl);

  /// Espacement vertical entre sections de page
  static const double sectionGap = 40;
  /// Espacement entre cartes / blocs
  static const double blockGap = 24;
  /// Espacement entre éléments inline
  static const double inlineGap = 12;
}
