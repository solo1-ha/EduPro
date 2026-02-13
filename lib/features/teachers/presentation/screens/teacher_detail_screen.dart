import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/design_system/colors.dart';
import '../../../../core/design_system/spacing.dart';
import '../../../../core/design_system/theme.dart';
import '../../../../core/design_system/text_styles.dart';
import '../../../../core/auth/pending_auth_action.dart';
import '../../../../core/design_system/widgets/app_badge.dart';
import '../../../../features/auth/presentation/providers/auth_controller.dart';
import '../../../../shared/widgets/app_footer.dart';
import '../../../../shared/widgets/app_header.dart';
import '../../../../shared/widgets/auth_required_modal.dart';
import '../../../../shared/widgets/booking_card.dart';
import '../../domain/entities/teacher_entity.dart';
import '../providers/teacher_detail_provider.dart';

/// Profil enseignant type maquette : carte profil, métriques, matières, à propos, style, avis, sidebar réservation.
class TeacherDetailScreen extends ConsumerWidget {
  const TeacherDetailScreen({super.key, required this.teacherId});

  final String teacherId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final teacherAsync = ref.watch(teacherDetailProvider(teacherId));
    final isLoggedIn = ref.watch(authControllerProvider).value != null;

    return Scaffold(
      backgroundColor: AppColors.backgroundPage,
      body: teacherAsync.when(
        data: (teacher) => CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: AppHeader(
                title: 'EduPro',
                showBecomeTeacher: false,
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final narrow = constraints.maxWidth < 900;
                    if (narrow) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _ProfileContent(teacher: teacher),
                          const SizedBox(height: AppSpacing.xl),
                          _BookingSidebar(
                            teacher: teacher,
                            isLoggedIn: isLoggedIn,
                            ref: ref,
                          ),
                        ],
                      );
                    }
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 2,
                          child: _ProfileContent(teacher: teacher),
                        ),
                        const SizedBox(width: AppSpacing.xl),
                        SizedBox(
                          width: 360,
                          child: _BookingSidebar(
                            teacher: teacher,
                            isLoggedIn: isLoggedIn,
                            ref: ref,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
            const SliverToBoxAdapter(child: AppFooter(brandName: 'EduPro', dark: true)),
          ],
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 48, color: AppColors.textSecondary),
              const SizedBox(height: AppSpacing.lg),
              Text('Erreur: $e'),
              const SizedBox(height: AppSpacing.lg),
              ElevatedButton(
                onPressed: () => context.pop(),
                child: const Text('Retour'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileContent extends StatelessWidget {
  const _ProfileContent({required this.teacher});

  final TeacherEntity teacher;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _ProfileCard(teacher: teacher),
        const SizedBox(height: AppSpacing.lg),
        _SubjectsSection(teacher: teacher),
        const SizedBox(height: AppSpacing.xl),
        _AboutSection(bio: teacher.bio),
        const SizedBox(height: AppSpacing.xl),
        _TeachingStyleSection(),
        const SizedBox(height: AppSpacing.xl),
        _ReviewsSection(rating: teacher.rating),
      ],
    );
  }
}

class _ProfileCard extends StatelessWidget {
  const _ProfileCard({required this.teacher});

  final TeacherEntity teacher;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppTheme.borderRadiusLg,
        boxShadow: AppTheme.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundColor: AppColors.backgroundInput,
                    child: Text(
                      teacher.fullName.isNotEmpty
                          ? teacher.fullName[0].toUpperCase()
                          : '?',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                    ),
                  ),
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Container(
                      width: 16,
                      height: 16,
                      decoration: const BoxDecoration(
                        color: AppColors.success,
                        shape: BoxShape.circle,
                        border: Border.fromBorderSide(
                          BorderSide(color: AppColors.surface, width: 2),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: AppSpacing.lg),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          teacher.fullName,
                          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                                color: AppColors.textPrimary,
                              ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        const AppBadge(
                          label: 'Mieux notée',
                          uppercase: true,
                          backgroundColor: AppColors.backgroundBadge,
                          foregroundColor: AppColors.primary,
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Row(
                      children: [
                        Icon(Icons.location_on_rounded,
                            size: 18, color: AppColors.textSecondary),
                        const SizedBox(width: AppSpacing.xs),
                        Text(
                          '${teacher.location} (GMT +0)',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Row(
                      children: [
                        Text(
                          '${teacher.rating} (124 avis)',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: AppColors.textPrimary,
                                fontWeight: FontWeight.w500,
                              ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        ...List.generate(5, (_) => const Icon(Icons.star_rounded, color: AppColors.ratingStar, size: 18)),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      '1240 cours donnés',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
          Row(
            children: [
              _MetricChip(value: '98%', label: 'Taux de réussite'),
              const SizedBox(width: AppSpacing.md),
              _MetricChip(value: '15m', label: 'Temps de réponse'),
              const SizedBox(width: AppSpacing.md),
              _MetricChip(value: '8+', label: 'Années d\'exp.'),
              const SizedBox(width: AppSpacing.md),
              _MetricChip(value: 'Ang', label: 'Langue maternelle'),
            ],
          ),
        ],
      ),
    );
  }
}

class _MetricChip extends StatelessWidget {
  const _MetricChip({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: AppSpacing.md,
          horizontal: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: AppColors.backgroundPage,
          borderRadius: AppTheme.borderRadiusSm,
          boxShadow: AppTheme.cardShadow,
        ),
        child: Column(
          children: [
            Text(
              value,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w700,
                  ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              label,
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _SubjectsSection extends StatelessWidget {
  const _SubjectsSection({required this.teacher});

  final TeacherEntity teacher;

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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Matières enseignées & Spécialités',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: teacher.subjects
                .map((s) => AppBadge(label: s, uppercase: false))
                .toList(),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            'NIVEAUX D\'ENSEIGNEMENT',
            style: AppTextStyles.labelUppercase(context),
          ),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: const [
              AppBadge(label: 'Lycée'),
              AppBadge(label: 'Université / Supérieur'),
              AppBadge(label: 'Niveau Master/Doctorat'),
            ],
          ),
        ],
      ),
    );
  }
}

class _AboutSection extends StatelessWidget {
  const _AboutSection({required this.bio});

  final String bio;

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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'À propos',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            bio,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.5),
          ),
        ],
      ),
    );
  }
}

class _TeachingStyleSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    const items = [
      'Démonstrations visuelles avec tableaux blancs interactifs',
      'Préparation spécifique aux examens (AP, IB, SAT)',
      'Techniques de résolution de problèmes',
      'Aide aux devoirs et évaluations périodiques',
    ];
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppTheme.borderRadiusLg,
        boxShadow: AppTheme.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Style d\'enseignement',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
          ),
          const SizedBox(height: AppSpacing.md),
          ...items.map(
            (e) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.check_circle_rounded,
                      color: AppColors.primary, size: 20),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Text(
                      e,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ReviewsSection extends StatelessWidget {
  const _ReviewsSection({required this.rating});

  final double rating;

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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Avis et notes',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
              ),
              TextButton(
                onPressed: () {},
                child: Text(
                  'Voir les 124 avis',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          _ReviewTile(
            name: 'James D.',
            subtitle: 'Étudiant en Calcul II',
            text: 'Sarah m\'a aidé à préparer mon examen. Méthode claire et patiente.',
            date: 'PUBLIÉ IL Y A 2 JOURS',
          ),
          const SizedBox(height: AppSpacing.lg),
          _ReviewTile(
            name: 'Maria L.',
            subtitle: 'Étudiante en Physique IB',
            text: 'Excellente enseignante, je recommande vivement.',
            date: 'PUBLIÉ IL Y A 1 SEMAINE',
          ),
        ],
      ),
    );
  }
}

class _ReviewTile extends StatelessWidget {
  const _ReviewTile({
    required this.name,
    required this.subtitle,
    required this.text,
    required this.date,
  });

  final String name;
  final String subtitle;
  final String text;
  final String date;

  @override
  Widget build(BuildContext context) {
    final initial = name.isNotEmpty ? name[0] : '?';
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 20,
          backgroundColor: AppColors.primary.withValues(alpha: 0.2),
          child: Text(
            initial,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w700,
                ),
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
              ),
              Text(
                subtitle,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: AppSpacing.xs),
              Row(
                children: List.generate(
                  5,
                  (_) => const Icon(Icons.star_rounded,
                      color: AppColors.ratingStar, size: 16),
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                '"$text"',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                date,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textHint,
                      letterSpacing: 0.5,
                    ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _BookingSidebar extends StatelessWidget {
  const _BookingSidebar({
    required this.teacher,
    required this.isLoggedIn,
    required this.ref,
  });

  final TeacherEntity teacher;
  final bool isLoggedIn;
  final WidgetRef ref;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        BookingCard(
          priceLabel: '${teacher.hourlyRate} GNF',
          nextAvailability: 'Demain, 10:00',
          onBook: () => _onBook(context, ref, teacher, isLoggedIn),
          onMessage: () {},
          trialText: 'Essai gratuit de 15 minutes pour les nouveaux étudiants',
        ),
        const SizedBox(height: AppSpacing.lg),
        _VerificationCard(
          icon: Icons.check_circle_rounded,
          iconColor: AppColors.success,
          title: 'Antécédents Vérifiés',
          subtitle: 'Identité et diplômes vérifiés',
        ),
        const SizedBox(height: AppSpacing.sm),
        _VerificationCard(
          icon: Icons.shield_rounded,
          iconColor: AppColors.primary,
          title: 'Paiements Sécurisés',
          subtitle: 'Garantie 100% satisfait ou remboursé',
        ),
        const SizedBox(height: AppSpacing.sm),
        Container(
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            color: AppColors.backgroundPage,
            borderRadius: AppTheme.borderRadiusLg,
            boxShadow: AppTheme.cardShadow,
          ),
          child: Column(
            children: [
              Icon(Icons.location_on_rounded,
                  size: 48, color: AppColors.primary.withValues(alpha: 0.5)),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'DISPONIBLE EN LIGNE & EN PERSONNE',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.5,
                    ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _onBook(
    BuildContext context,
    WidgetRef ref,
    TeacherEntity teacher,
    bool isLoggedIn,
  ) {
    if (isLoggedIn) {
      context.push('/book/${teacher.id}');
      return;
    }
    ref.read(pendingAuthActionProvider.notifier).setPendingBooking(
          teacherId: teacher.id,
          teacherName: teacher.fullName,
        );
    showDialog<void>(
      context: context,
      builder: (ctx) => AuthRequiredModal(
        onLogin: () => context.push('/login'),
        onRegister: () => context.push('/register'),
        onContinueExploring: () {},
      ),
    );
  }
}

class _VerificationCard extends StatelessWidget {
  const _VerificationCard({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.backgroundPage,
        borderRadius: AppTheme.borderRadiusLg,
        boxShadow: AppTheme.cardShadow,
      ),
      child: Row(
        children: [
          Icon(icon, size: 28, color: iconColor),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                ),
                Text(
                  subtitle,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
