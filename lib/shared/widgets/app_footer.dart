import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/design_system/colors.dart';
import '../../core/design_system/theme.dart';

/// Footer type maquettes : logo, description, colonnes de liens, copyright.
class AppFooter extends StatelessWidget {
  const AppFooter({
    super.key,
    this.brandName = 'EduPro',
    this.description =
        'Connecter les professeurs passionnés avec des esprits curieux pour des expériences d\'apprentissage personnalisées.',
    this.copyright = '© 2024 EduPro. Tous droits réservés.',
    this.dark = false,
  });

  final String brandName;
  final String description;
  final String copyright;
  final bool dark;

  @override
  Widget build(BuildContext context) {
    final bg = dark ? AppColors.primaryDark : AppColors.backgroundPage;
    final textColor = dark ? Colors.white70 : AppColors.textSecondary;
    final titleColor = dark ? Colors.white : AppColors.textPrimary;
    final linkColor = dark ? Colors.white : AppColors.textPrimary;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 24),
      color: bg,
      child: Column(
        children: [
          if (MediaQuery.sizeOf(context).width >= 800)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _FooterLogo(brandName: brandName, dark: dark),
                      const SizedBox(height: 16),
                      Text(
                        description,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: textColor,
                              height: 1.5,
                            ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          _SocialIcon(icon: Icons.facebook, dark: dark),
                          const SizedBox(width: 12),
                          _SocialIcon(icon: Icons.alternate_email, dark: dark),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 48),
                Expanded(
                  child: _FooterColumn(
                    title: 'Liens Rapides',
                    links: const [
                      ('Trouver un Tuteur', '/teachers'),
                      ('Devenir Enseignant', '/'),
                      ('Comment ça marche', '/'),
                      ('Témoignages', '/'),
                    ],
                    titleColor: titleColor,
                    linkColor: linkColor,
                  ),
                ),
                Expanded(
                  child: _FooterColumn(
                    title: 'Support',
                    links: const [
                      ('Centre d\'aide', '/'),
                      ('Conditions d\'utilisation', '/'),
                      ('Politique de confidentialité', '/'),
                      ('Nous contacter', '/'),
                    ],
                    titleColor: titleColor,
                    linkColor: linkColor,
                  ),
                ),
              ],
            )
          else
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _FooterLogo(brandName: brandName, dark: dark),
                const SizedBox(height: 16),
                Text(
                  description,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: textColor,
                      ),
                ),
                const SizedBox(height: 24),
                Text(
                  copyright,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: textColor,
                      ),
                ),
              ],
            ),
          const SizedBox(height: 32),
          Center(
            child: Text(
              copyright,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: textColor,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FooterLogo extends StatelessWidget {
  const _FooterLogo({required this.brandName, required this.dark});

  final String brandName;
  final bool dark;

  @override
  Widget build(BuildContext context) {
    final color = dark ? Colors.white : AppColors.primary;
    return GestureDetector(
      onTap: () => GoRouter.of(context).go('/'),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(AppTheme.radiusSm),
            ),
            child: Icon(
              Icons.school_rounded,
              color: dark ? AppColors.primaryDark : Colors.white,
              size: 18,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            brandName,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
          ),
        ],
      ),
    );
  }
}

class _FooterColumn extends StatelessWidget {
  const _FooterColumn({
    required this.title,
    required this.links,
    required this.titleColor,
    required this.linkColor,
  });

  final String title;
  final List<(String, String)> links;
  final Color titleColor;
  final Color linkColor;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: titleColor,
                fontWeight: FontWeight.w600,
              ),
        ),
        const SizedBox(height: 12),
        ...links.map(
          (e) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: GestureDetector(
              onTap: () => GoRouter.of(context).go(e.$2),
              child: Text(
                e.$1,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: linkColor,
                    ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _SocialIcon extends StatelessWidget {
  const _SocialIcon({required this.icon, required this.dark});

  final IconData icon;
  final bool dark;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: dark ? Colors.white24 : AppColors.border,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Icon(icon, size: 20, color: dark ? Colors.white : AppColors.textSecondary),
        ),
      ),
    );
  }
}
