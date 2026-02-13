import 'package:flutter/material.dart';
import '../colors.dart';
import '../spacing.dart';
import '../theme.dart';

/// Bouton principal CTA (maquettes: bleu plein, coins arrondis).
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    this.onPressed,
    this.icon,
    this.trailingIcon = false,
    this.isLoading = false,
    this.minWidth,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool trailingIcon;
  final bool isLoading;
  final double? minWidth;

  @override
  Widget build(BuildContext context) {
    final content = isLoading
        ? const SizedBox(
            height: 24,
            width: 24,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: AppColors.textOnPrimary,
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null && !trailingIcon) ...[
                Icon(icon, size: 20, color: AppColors.textOnPrimary),
                const SizedBox(width: AppSpacing.sm),
              ],
              Text(
                label,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: AppColors.textOnPrimary,
                      fontWeight: FontWeight.w600,
                    ),
              ),
              if (icon != null && trailingIcon) ...[
                const SizedBox(width: AppSpacing.sm),
                Icon(icon, size: 20, color: AppColors.textOnPrimary),
              ],
            ],
          );

    return SizedBox(
      width: minWidth ?? double.infinity,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.textOnPrimary,
          elevation: 0,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.xl,
            vertical: AppSpacing.lg,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: AppTheme.borderRadiusMd,
          ),
        ),
        child: content,
      ),
    );
  }
}
