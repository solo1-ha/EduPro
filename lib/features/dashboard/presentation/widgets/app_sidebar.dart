import 'package:flutter/material.dart';

import '../../../../core/design_system/colors.dart';
import '../../../../core/design_system/theme.dart';

/// Sidebar de navigation type dashboards (élève / enseignant).
class AppSidebar extends StatelessWidget {
  const AppSidebar({
    super.key,
    required this.items,
    this.selectedIndex = 0,
    required this.onSelect,
    this.helpTitle,
    this.helpSubtitle,
    this.helpButtonLabel,
    this.bottomCard,
  });

  final List<SidebarItem> items;
  final int selectedIndex;
  final ValueChanged<int> onSelect;
  final String? helpTitle;
  final String? helpSubtitle;
  final String? helpButtonLabel;
  final Widget? bottomCard;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 260,
      color: AppColors.surface,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(24),
            child: Row(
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
                  'EduPro',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          ...List.generate(items.length, (i) {
            final item = items[i];
            final selected = selectedIndex == i;
            return _SidebarTile(
              icon: item.icon,
              label: item.label,
              selected: selected,
              onTap: () => onSelect(i),
            );
          }),
          const Spacer(),
          if (helpTitle != null) ...[
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.backgroundInput,
                  borderRadius: AppTheme.borderRadiusMd,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      helpTitle!,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                    ),
                    if (helpSubtitle != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        helpSubtitle!,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                    if (helpButtonLabel != null) ...[
                      const SizedBox(height: 12),
                      OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: AppColors.border),
                          foregroundColor: AppColors.textSecondary,
                        ),
                        child: Text(helpButtonLabel!),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
          if (bottomCard != null) ...[
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: bottomCard,
            ),
            const SizedBox(height: 16),
          ],
        ],
      ),
    );
  }
}

class SidebarItem {
  const SidebarItem({required this.icon, required this.label});
  final IconData icon;
  final String label;
}

class _SidebarTile extends StatelessWidget {
  const _SidebarTile({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: Material(
        color: selected
            ? AppColors.backgroundLightBlue.withValues(alpha: 0.5)
            : Colors.transparent,
        borderRadius: AppTheme.borderRadiusMd,
        child: InkWell(
          onTap: onTap,
          borderRadius: AppTheme.borderRadiusMd,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            child: Row(
              children: [
                Icon(
                  icon,
                  size: 22,
                  color: selected ? AppColors.primary : AppColors.textSecondary,
                ),
                const SizedBox(width: 12),
                Text(
                  label,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                        color: selected ? AppColors.primary : AppColors.textSecondary,
                      ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
