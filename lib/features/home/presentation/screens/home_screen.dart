import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/design_system/colors.dart';
import '../../../../core/design_system/spacing.dart';
import '../../../../core/design_system/theme.dart';
import '../../../../core/design_system/widgets/primary_button.dart';
import '../../../../core/design_system/widgets/secondary_button.dart';
import '../../../../core/design_system/widgets/verification_badge.dart';
import '../../../../shared/widgets/app_footer.dart';
import '../../../../shared/widgets/app_header.dart';

/// Page d'accueil type maquette : hero, badge vérifié, barre de recherche, stats, catégories, CTA, footer.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppColors.backgroundPage,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: AppHeader(
              title: 'EduPro',
              showBecomeTeacher: true,
            ),
          ),
          SliverToBoxAdapter(
            child: _HeroSection(),
          ),
          SliverToBoxAdapter(
            child: _CategoriesSection(),
          ),
          SliverToBoxAdapter(
            child: _CtaSection(),
          ),
          const SliverToBoxAdapter(
            child: AppFooter(brandName: 'EduPro'),
          ),
        ],
      ),
    );
  }
}

class _HeroSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xl,
        vertical: AppSpacing.section,
      ),
      decoration: const BoxDecoration(
        color: AppColors.backgroundLightBlue,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
      ),
      child: Column(
        children: [
          const VerificationBadge(
            text: 'Plus de 500 enseignants experts vérifiés',
          ),
          const SizedBox(height: AppSpacing.xl),
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                    height: 1.2,
                  ),
              children: const [
                TextSpan(text: "Trouvez l'enseignant à domicile "),
                TextSpan(
                  text: 'parfait',
                  style: TextStyle(color: AppColors.primary),
                ),
                TextSpan(text: ' dès aujourd\'hui.'),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            "Un apprentissage personnalisé en tête-à-tête, adapté aux besoins de votre enfant. "
            "Des éducateurs experts directement chez vous ou en ligne.",
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppColors.textSecondary,
                ),
          ),
          const SizedBox(height: AppSpacing.xl),
          _SearchBarHero(),
          const SizedBox(height: AppSpacing.xl),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.star_rounded, color: AppColors.ratingStar, size: 22),
              const SizedBox(width: AppSpacing.xs),
              Text(
                '4.9/5 Note Moyenne',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w500,
                    ),
              ),
              const SizedBox(width: AppSpacing.xxl),
              Icon(Icons.people_rounded, color: AppColors.primary, size: 22),
              const SizedBox(width: AppSpacing.xs),
              Text(
                '12k+ Étudiants Actifs',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w500,
                    ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SearchBarHero extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final narrow = MediaQuery.sizeOf(context).width < 700;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppTheme.radiusXl),
        boxShadow: AppTheme.cardShadow,
      ),
      child: narrow
          ? Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _SearchField(hint: 'Matière (ex: Maths)', icon: Icons.menu_book_rounded),
                const SizedBox(height: AppSpacing.sm),
                _SearchField(hint: 'Niveau (ex: Lycée)', icon: Icons.school_rounded),
                const SizedBox(height: AppSpacing.sm),
                _SearchField(hint: 'Ville', icon: Icons.location_on_rounded),
                const SizedBox(height: AppSpacing.sm),
                SizedBox(
                  width: double.infinity,
                  child: PrimaryButton(
                    label: 'Trouver un enseignant',
                    icon: Icons.search_rounded,
                    onPressed: () => context.push('/teachers'),
                  ),
                ),
              ],
            )
          : Row(
              children: [
                Expanded(
                  child: _SearchField(hint: 'Matière (ex: Maths)', icon: Icons.menu_book_rounded),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: _SearchField(hint: 'Niveau (ex: Lycée)', icon: Icons.school_rounded),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: _SearchField(hint: 'Ville', icon: Icons.location_on_rounded),
                ),
                const SizedBox(width: AppSpacing.sm),
                PrimaryButton(
                  label: 'Trouver un enseignant',
                  icon: Icons.search_rounded,
                  minWidth: 200,
                  onPressed: () => context.push('/teachers'),
                ),
              ],
            ),
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField({required this.hint, required this.icon});

  final String hint;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.backgroundInput,
      borderRadius: AppTheme.borderRadiusMd,
      child: InkWell(
        onTap: () => context.push('/teachers'),
        borderRadius: AppTheme.borderRadiusMd,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          child: Row(
            children: [
              Icon(icon, size: 20, color: AppColors.textHint),
              const SizedBox(width: AppSpacing.sm),
              Text(
                hint,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.textHint,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CategoriesSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xl,
        vertical: AppSpacing.section,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Explorez les Catégories Populaires',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Les matières les plus demandées par notre communauté ce mois-ci',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                  ),
                ],
              ),
              if (MediaQuery.sizeOf(context).width >= 600)
                TextButton.icon(
                  onPressed: () => context.push('/teachers'),
                  icon: const Icon(Icons.arrow_forward_rounded, size: 18, color: AppColors.primary),
                  label: const Text(
                    'Voir toutes les matières',
                    style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600),
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
          LayoutBuilder(
            builder: (context, constraints) {
              final crossAxisCount = constraints.maxWidth > 900 ? 3 : (constraints.maxWidth > 500 ? 2 : 1);
              return GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: crossAxisCount,
                mainAxisSpacing: AppSpacing.lg,
                crossAxisSpacing: AppSpacing.lg,
                childAspectRatio: 0.85,
                children: const [
                  _CategoryCard(
                    title: 'Mathématiques',
                    description: 'Algèbre, géométrie, calcul et statistiques pour tous les niveaux.',
                    count: '120+ Enseignants Disponibles',
                    icon: Icons.calculate_rounded,
                  ),
                  _CategoryCard(
                    title: 'Anglais',
                    description: 'Conversation, grammaire, préparation aux examens et business English.',
                    count: '95+ Enseignants Disponibles',
                    icon: Icons.translate_rounded,
                  ),
                  _CategoryCard(
                    title: 'Informatique',
                    description: 'Programmation, algorithmes, développement web et data science.',
                    count: '80+ Enseignants Disponibles',
                    icon: Icons.code_rounded,
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({
    required this.title,
    required this.description,
    required this.count,
    required this.icon,
  });

  final String title;
  final String description;
  final String count;
  final IconData icon;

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
          Icon(icon, size: 40, color: AppColors.primary),
          const SizedBox(height: AppSpacing.md),
          Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Expanded(
            child: Text(
              description,
              style: Theme.of(context).textTheme.bodySmall,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          GestureDetector(
            onTap: () => context.push('/teachers'),
            child: Text(
              count,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CtaSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl, vertical: AppSpacing.section),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl, vertical: AppSpacing.xxl),
        decoration: BoxDecoration(
          color: AppColors.primaryDark,
          borderRadius: AppTheme.borderRadiusXl,
          boxShadow: AppTheme.cardShadow,
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final narrow = constraints.maxWidth < 700;
            return Flex(
              direction: narrow ? Axis.vertical : Axis.horizontal,
              crossAxisAlignment: narrow ? CrossAxisAlignment.stretch : CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  flex: narrow ? 0 : 1,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: narrow ? MainAxisSize.min : MainAxisSize.max,
                    children: [
                      Text(
                        'Prêt à améliorer vos notes?',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        "N'attendez pas le prochain examen. Commencez votre voyage vers l'excellence académique aujourd'hui avec un plan d'apprentissage personnalisé.",
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Colors.white70,
                              height: 1.5,
                            ),
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      Wrap(
                        spacing: AppSpacing.sm,
                        runSpacing: AppSpacing.sm,
                        children: [
                          PrimaryButton(
                            label: 'Réserver un cours maintenant',
                            minWidth: null,
                            onPressed: () => context.push('/teachers'),
                          ),
                          SecondaryButton(
                            label: 'Voir les Tarifs',
                            light: true,
                            onPressed: () => context.push('/teachers'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                if (!narrow)
                  const SizedBox(width: AppSpacing.xl),
                if (!narrow)
                  SizedBox(
                    width: 200,
                    height: 140,
                    child: CustomPaint(
                      painter: _IllustrationPainter(),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// Placeholder léger pour l'illustration (évite une image non optimisée).
class _IllustrationPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.15)
      ..style = PaintingStyle.fill;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, size.width, size.height),
        const Radius.circular(16),
      ),
      paint,
    );
    final iconPaint = Paint()..color = Colors.white38;
    // Simple shapes suggesting people/books
    canvas.drawCircle(Offset(size.width * 0.35, size.height * 0.5), 20, iconPaint);
    canvas.drawCircle(Offset(size.width * 0.65, size.height * 0.5), 20, iconPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
