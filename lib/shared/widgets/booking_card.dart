import 'package:flutter/material.dart';
import '../../core/design_system/colors.dart';
import '../../core/design_system/spacing.dart';
import '../../core/design_system/theme.dart';
import '../../core/design_system/widgets/primary_button.dart';
import '../../core/design_system/widgets/secondary_button.dart';

/// Carte sticky type profil enseignant : prix, disponibilité, CTA réserver / message.
class BookingCard extends StatelessWidget {
  const BookingCard({
    super.key,
    required this.priceLabel,
    this.nextAvailability,
    this.onBook,
    this.onMessage,
    this.trialText = 'Essai gratuit de 15 minutes pour les nouveaux étudiants',
  });

  final String priceLabel;
  final String? nextAvailability;
  final VoidCallback? onBook;
  final VoidCallback? onMessage;
  final String? trialText;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppTheme.borderRadiusLg,
        boxShadow: AppTheme.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            priceLabel,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
          ),
          Text(
            'par heure',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
          ),
          if (nextAvailability != null) ...[
            const SizedBox(height: AppSpacing.lg),
            InkWell(
              onTap: () {},
              borderRadius: AppTheme.borderRadiusSm,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                child: Row(
                  children: [
                    Icon(Icons.calendar_today_rounded, size: 18, color: AppColors.textSecondary),
                    const SizedBox(width: AppSpacing.sm),
                    Text(
                      'PROCHAINE DISPONIBILITÉ',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.5,
                          ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Text(
                      nextAvailability!,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    const Spacer(),
                    Icon(Icons.arrow_forward_ios_rounded, size: 12, color: AppColors.textSecondary),
                  ],
                ),
              ),
            ),
          ],
          const SizedBox(height: AppSpacing.lg),
          PrimaryButton(
            label: 'Réserver un cours',
            trailingIcon: true,
            icon: Icons.arrow_forward_rounded,
            onPressed: onBook,
          ),
          const SizedBox(height: AppSpacing.sm),
          SecondaryButton(
            label: 'Envoyer un message',
            icon: Icons.message_rounded,
            onPressed: onMessage,
          ),
          if (trialText != null && trialText!.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.md),
            Text(
              trialText!,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
            ),
          ],
        ],
      ),
    );
  }
}
