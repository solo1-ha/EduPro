import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/design_system/colors.dart';
import '../../../../core/design_system/spacing.dart';
import '../../../../core/design_system/theme.dart';
import '../../../../core/auth/pending_auth_action.dart';
import '../../../../features/auth/presentation/providers/auth_controller.dart';
import '../../../../shared/widgets/app_footer.dart';
import '../../../../shared/widgets/app_header.dart';
import '../../../../shared/widgets/auth_required_modal.dart';
import '../../../../shared/widgets/teacher_card.dart';
import '../../domain/entities/teacher_entity.dart';
import '../providers/teacher_filters_provider.dart';
import '../providers/teachers_controller.dart';

/// Liste enseignants type maquette : header avec search, sidebar filtres, grille cartes, pagination, footer.
class TeachersListScreen extends ConsumerStatefulWidget {
  const TeachersListScreen({super.key});

  @override
  ConsumerState<TeachersListScreen> createState() => _TeachersListScreenState();
}

class _TeachersListScreenState extends ConsumerState<TeachersListScreen> {
  int _currentPage = 1;
  static const int _pageSize = 9;

  @override
  Widget build(BuildContext context) {
    final teachersState = ref.watch(filteredTeachersProvider);
    final filters = ref.watch(teacherFiltersProvider);
    final isLoggedIn = ref.watch(authControllerProvider).value != null;
    final narrow = MediaQuery.sizeOf(context).width < 900;

    return Scaffold(
      backgroundColor: AppColors.backgroundPage,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: AppHeader(
              title: 'EduPro',
              showSearch: true,
              searchHint: 'Rechercher une matière ou un prof...',
              onSearchTap: () {},
              showBecomeTeacher: true,
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.lg, AppSpacing.lg, 0),
              child: narrow
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _FiltersSidebar(
                          filters: filters,
                          ref: ref,
                          onReset: () => ref.read(teacherFiltersProvider.notifier).clear(),
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        _MainContent(
                          teachersState: teachersState,
                          isLoggedIn: isLoggedIn,
                          ref: ref,
                          currentPage: _currentPage,
                          pageSize: _pageSize,
                          onPageChanged: (p) => setState(() => _currentPage = p),
                        ),
                      ],
                    )
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 280,
                          child: _FiltersSidebar(
                            filters: filters,
                            ref: ref,
                            onReset: () => ref.read(teacherFiltersProvider.notifier).clear(),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.xl),
                        Expanded(
                          child: _MainContent(
                            teachersState: teachersState,
                            isLoggedIn: isLoggedIn,
                            ref: ref,
                            currentPage: _currentPage,
                            pageSize: _pageSize,
                            onPageChanged: (p) => setState(() => _currentPage = p),
                          ),
                        ),
                      ],
                    ),
            ),
          ),
          const SliverToBoxAdapter(child: AppFooter(brandName: 'EduPro')),
        ],
      ),
    );
  }
}

class _FiltersSidebar extends StatelessWidget {
  const _FiltersSidebar({
    required this.filters,
    required this.ref,
    required this.onReset,
  });

  final TeacherFilters filters;
  final WidgetRef ref;
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppTheme.borderRadiusMd,
        boxShadow: AppTheme.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Filtres',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
              ),
              TextButton(
                onPressed: onReset,
                child: Text(
                  'Réinitialiser',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w500,
                      ),
                ),
              ),
            ],
          ),
          const Divider(height: AppSpacing.lg),
          _FilterRow(
            label: 'MATIÈRE',
            child: _DropdownField(
              value: filters.subject ?? 'Mathématiques',
              onTap: () => _showSubjectFilter(context, ref),
            ),
          ),
          const Divider(height: AppSpacing.lg),
          _FilterRow(
            label: 'NIVEAU',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _LevelChip(label: 'Primaire', selected: true, onTap: () {}),
                _LevelChip(label: 'Secondaire', selected: true, onTap: () {}),
                _LevelChip(label: 'Université', selected: false, onTap: () {}),
              ],
            ),
          ),
          const Divider(height: AppSpacing.lg),
          _FilterRow(
            label: 'LOCALISATION',
            child: _DropdownField(
              value: filters.city ?? 'Paris, France',
              leadingIcon: Icons.location_on_outlined,
              onTap: () => _showCityFilter(context, ref),
            ),
          ),
          const Divider(height: AppSpacing.lg),
          _FilterRow(
            label: 'TARIF',
            child: Text(
              '${filters.maxPrice ?? 20000} - ${(filters.maxPrice ?? 80000)} GNF/h',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                shape: RoundedRectangleBorder(
                  borderRadius: AppTheme.borderRadiusSm,
                ),
              ),
              child: const Text('Appliquer les filtres'),
            ),
          ),
        ],
      ),
    );
  }

  void _showSubjectFilter(BuildContext context, WidgetRef ref) {
    ref.read(teachersControllerProvider).when(
          data: (list) {
            final subjects = <String>{};
            for (final t in list) {
              subjects.addAll(t.subjects);
            }
            final sorted = subjects.toList()..sort();
            showModalBottomSheet<void>(
              context: context,
              builder: (ctx) => ListView(
                shrinkWrap: true,
                children: [
                  const ListTile(
                      title: Text('Toutes les matières',
                          style: TextStyle(fontWeight: FontWeight.bold))),
                  ...sorted.map((s) => ListTile(
                        title: Text(s),
                        onTap: () {
                          ref.read(teacherFiltersProvider.notifier).setSubject(s);
                          Navigator.pop(ctx);
                        },
                      )),
                ],
              ),
            );
          },
          loading: () {},
          error: (_, __) {},
        );
  }

  void _showCityFilter(BuildContext context, WidgetRef ref) {
    ref.read(teachersControllerProvider).when(
          data: (list) {
            final cities = list.map((t) => t.location).toSet().toList()..sort();
            showModalBottomSheet<void>(
              context: context,
              builder: (ctx) => ListView(
                shrinkWrap: true,
                children: [
                  const ListTile(
                      title: Text('Toutes les villes',
                          style: TextStyle(fontWeight: FontWeight.bold))),
                  ...cities.map((c) => ListTile(
                        title: Text(c),
                        onTap: () {
                          ref.read(teacherFiltersProvider.notifier).setCity(c);
                          Navigator.pop(ctx);
                        },
                      )),
                ],
              ),
            );
          },
          loading: () {},
          error: (_, __) {},
        );
  }
}

class _FilterRow extends StatelessWidget {
  const _FilterRow({required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary,
                letterSpacing: 0.5,
              ),
        ),
        const SizedBox(height: AppSpacing.sm),
        child,
      ],
    );
  }
}

class _DropdownField extends StatelessWidget {
  const _DropdownField({
    required this.value,
    this.leadingIcon,
    required this.onTap,
  });

  final String value;
  final IconData? leadingIcon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.backgroundInput,
      borderRadius: AppTheme.borderRadiusSm,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppTheme.borderRadiusSm,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm,
          ),
          child: Row(
            children: [
              if (leadingIcon != null) ...[
                Icon(leadingIcon, size: 18, color: AppColors.textSecondary),
                const SizedBox(width: AppSpacing.sm),
              ],
              Expanded(
                child: Text(
                  value,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
              const Icon(Icons.keyboard_arrow_down_rounded, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class _LevelChip extends StatelessWidget {
  const _LevelChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
      child: InkWell(
        onTap: onTap,
        child: Row(
          children: [
            Icon(
              selected ? Icons.check_box_rounded : Icons.radio_button_unchecked_rounded,
              size: 20,
              color: selected ? AppColors.primary : AppColors.textHint,
            ),
            const SizedBox(width: AppSpacing.sm),
            Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}

class _MainContent extends StatelessWidget {
  const _MainContent({
    required this.teachersState,
    required this.isLoggedIn,
    required this.ref,
    required this.currentPage,
    required this.pageSize,
    required this.onPageChanged,
  });

  final AsyncValue<List<TeacherEntity>> teachersState;
  final bool isLoggedIn;
  final WidgetRef ref;
  final int currentPage;
  final int pageSize;
  final ValueChanged<int> onPageChanged;

  @override
  Widget build(BuildContext context) {
    return teachersState.when(
      data: (teachers) {
        if (teachers.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.xxl),
              child: Text(
                'Aucun enseignant trouvé',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppColors.textSecondary,
                    ),
              ),
            ),
          );
        }
        final totalPages = (teachers.length / pageSize).ceil().clamp(1, 999);
        final start = (currentPage - 1) * pageSize;
        final end = (start + pageSize).clamp(0, teachers.length);
        final pageTeachers = teachers.sublist(start, end);
        final hasPagination = teachers.length > pageSize;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Profs de Maths à Paris',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      '${teachers.length} professeurs certifiés disponibles maintenant',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                    ),
                  ],
                ),
                DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: 'rating',
                    items: const [
                      DropdownMenuItem(value: 'rating', child: Text('Les mieux notés')),
                      DropdownMenuItem(value: 'price', child: Text('Prix')),
                    ],
                    onChanged: (_) {},
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xl),
            LayoutBuilder(
              builder: (context, constraints) {
                final crossAxisCount = constraints.maxWidth > 900
                    ? 3
                    : (constraints.maxWidth > 550 ? 2 : 1);
                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    mainAxisSpacing: AppSpacing.lg,
                    crossAxisSpacing: AppSpacing.lg,
                    childAspectRatio: 0.72,
                  ),
                  itemCount: pageTeachers.length,
                  itemBuilder: (context, index) {
                    final teacher = pageTeachers[index];
                    return TeacherCard(
                      teacher: teacher,
                      showVerified: true,
                      onBook: () => _onBookPressed(context, ref, teacher, isLoggedIn),
                    );
                  },
                );
              },
            ),
            if (hasPagination) ...[
              const SizedBox(height: AppSpacing.xl),
              _Pagination(
                currentPage: currentPage,
                totalPages: totalPages,
                onPageChanged: onPageChanged,
              ),
            ],
          ],
        );
      },
      loading: () => const Center(
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.xxl),
          child: CircularProgressIndicator(),
        ),
      ),
      error: (error, _) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 48, color: AppColors.textSecondary),
            const SizedBox(height: AppSpacing.lg),
            Text('Erreur: $error'),
            const SizedBox(height: AppSpacing.lg),
            ElevatedButton(
              onPressed: () => ref.read(teachersControllerProvider.notifier).refresh(),
              child: const Text('Réessayer'),
            ),
          ],
        ),
      ),
    );
  }

  void _onBookPressed(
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

class _Pagination extends StatelessWidget {
  const _Pagination({
    required this.currentPage,
    required this.totalPages,
    required this.onPageChanged,
  });

  final int currentPage;
  final int totalPages;
  final ValueChanged<int> onPageChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          icon: const Icon(Icons.chevron_left_rounded),
          onPressed: currentPage > 1 ? () => onPageChanged(currentPage - 1) : null,
        ),
        ...List.generate(totalPages.clamp(0, 12), (i) {
          final page = i + 1;
          final selected = page == currentPage;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Material(
              color: selected ? AppColors.primary : AppColors.surface,
              borderRadius: BorderRadius.circular(AppTheme.radiusSm),
              child: InkWell(
                onTap: () => onPageChanged(page),
                borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                child: SizedBox(
                  width: 36,
                  height: 36,
                  child: Center(
                    child: Text(
                      '$page',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: selected ? AppColors.textOnPrimary : AppColors.textPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ),
                ),
              ),
            ),
          );
        }),
        IconButton(
          icon: const Icon(Icons.chevron_right_rounded),
          onPressed: currentPage < totalPages ? () => onPageChanged(currentPage + 1) : null,
        ),
      ],
    );
  }
}
