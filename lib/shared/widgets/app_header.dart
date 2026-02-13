import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/design_system/colors.dart';
import '../../core/design_system/theme.dart';

/// Header fixe type maquettes : logo, liens, search (optionnel), CTA.
class AppHeader extends StatelessWidget implements PreferredSizeWidget {
  const AppHeader({
    super.key,
    this.title = 'EduPro',
    this.showSearch = false,
    this.searchHint = 'Rechercher une matière ou un prof...',
    this.onSearchTap,
    this.actions,
    this.showBecomeTeacher = false,
  });

  final String title;
  final bool showSearch;
  final String searchHint;
  final VoidCallback? onSearchTap;
  final List<Widget>? actions;
  final bool showBecomeTeacher;

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surface,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          child: Row(
            children: [
              _Logo(title: title),
              const SizedBox(width: 32),
              if (!_isNarrow(context)) ...[
                _NavLink(label: 'Comment ça marche', onTap: () {}),
                const SizedBox(width: 24),
                if (showBecomeTeacher)
                  _NavLink(label: 'Devenir Enseignant', onTap: () {}),
                if (showBecomeTeacher) const SizedBox(width: 24),
              ],
              const Spacer(),
              if (showSearch && !_isNarrow(context))
                Expanded(
                  flex: 2,
                  child: _SearchBar(
                    hint: searchHint,
                    onTap: onSearchTap,
                  ),
                ),
              if (showSearch && !_isNarrow(context)) const SizedBox(width: 16),
              if (actions != null) ...actions!,
              if (actions == null && !_isNarrow(context)) ...[
                TextButton(
                  onPressed: () => context.push('/login'),
                  child: Text(
                    'Se connecter',
                    style: TextStyle(color: AppColors.textPrimary),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () => context.push('/register'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: AppColors.textOnPrimary,
                    shape: RoundedRectangleBorder(
                      borderRadius: AppTheme.borderRadiusMd,
                    ),
                  ),
                  child: const Text("S'inscrire"),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  static bool _isNarrow(BuildContext context) {
    return MediaQuery.sizeOf(context).width < 900;
  }
}

class _Logo extends StatelessWidget {
  const _Logo({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => GoRouter.of(context).go('/'),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.school_rounded,
              color: AppColors.textOnPrimary,
              size: 22,
            ),
          ),
          const SizedBox(width: 10),
          Text(
            title,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
          ),
        ],
      ),
    );
  }
}

class _NavLink extends StatelessWidget {
  const _NavLink({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onTap,
      child: Text(
        label,
        style: TextStyle(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }
}

class _SearchBar extends StatelessWidget {
  const _SearchBar({required this.hint, this.onTap});

  final String hint;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.backgroundInput,
      borderRadius: BorderRadius.circular(AppTheme.radiusSearch),
      child: InkWell(
        onTap: onTap ?? () {},
        borderRadius: BorderRadius.circular(AppTheme.radiusSearch),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              Icon(Icons.search, size: 22, color: AppColors.textSecondary),
              const SizedBox(width: 12),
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
