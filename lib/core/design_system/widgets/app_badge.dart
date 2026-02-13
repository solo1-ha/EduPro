import 'package:flutter/material.dart';
import '../colors.dart';
import '../spacing.dart';
import '../theme.dart';

/// Badge style maquettes (ex: "MIEUX NOTÉE", "SECONDAIRE", tags matières).
class AppBadge extends StatelessWidget {
  const AppBadge({
    super.key,
    required this.label,
    this.backgroundColor,
    this.foregroundColor,
    this.uppercase = false,
  });

  final String label;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final bool uppercase;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: backgroundColor ?? AppColors.backgroundBadge,
        borderRadius: BorderRadius.circular(AppTheme.radiusXs),
        border: null,
      ),
      child: Text(
        uppercase ? label.toUpperCase() : label,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: foregroundColor ?? AppColors.primary,
              fontWeight: FontWeight.w600,
              fontSize: 11,
              letterSpacing: uppercase ? 0.5 : null,
            ),
      ),
    );
  }
}
