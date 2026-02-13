import 'package:flutter/material.dart';

import '../../../../core/design_system/colors.dart';
import '../../../../core/design_system/spacing.dart';
import '../../../../core/design_system/theme.dart';
import '../widgets/app_sidebar.dart';

/// Tableau de bord enseignant : sidebar, KPIs, planning semaine, prochains cours, progression.
class TeacherDashboardScreen extends StatefulWidget {
  const TeacherDashboardScreen({super.key});

  @override
  State<TeacherDashboardScreen> createState() => _TeacherDashboardScreenState();
}

class _TeacherDashboardScreenState extends State<TeacherDashboardScreen> {
  int _navIndex = 0;
  bool _scheduleWeek = true;

  @override
  Widget build(BuildContext context) {
    final narrow = MediaQuery.sizeOf(context).width < 1000;
    return Scaffold(
      backgroundColor: AppColors.backgroundPage,
      body: Row(
        children: [
          AppSidebar(
            items: const [
              SidebarItem(icon: Icons.dashboard_rounded, label: 'Tableau de bord'),
              SidebarItem(icon: Icons.calendar_month_rounded, label: 'Mon planning'),
              SidebarItem(icon: Icons.people_rounded, label: 'Mes élèves'),
              SidebarItem(icon: Icons.account_balance_wallet_rounded, label: 'Revenus'),
              SidebarItem(icon: Icons.chat_rounded, label: 'Messages'),
              SidebarItem(icon: Icons.settings_rounded, label: 'Paramètres'),
            ],
            selectedIndex: _navIndex,
            onSelect: (i) => setState(() => _navIndex = i),
            bottomCard: _ProUpsellCard(),
          ),
          Expanded(
            child: Column(
              children: [
                _TeacherHeader(),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: narrow
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              _TeacherWelcome(),
                              const SizedBox(height: AppSpacing.lg),
                              _TeacherKpis(),
                              const SizedBox(height: AppSpacing.xl),
                                    _ScheduleSection(
                                      isWeek: _scheduleWeek,
                                      onWeekTap: () => setState(() => _scheduleWeek = true),
                                      onMonthTap: () => setState(() => _scheduleWeek = false),
                                    ),
                              const SizedBox(height: AppSpacing.xl),
                              _UpcomingTeacherCourses(),
                              const SizedBox(height: AppSpacing.xl),
                              _ProgressCard(),
                              const SizedBox(height: AppSpacing.xl),
                              _RecentSessions(),
                            ],
                          )
                        : Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                flex: 2,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.stretch,
                                  children: [
                                    _TeacherWelcome(),
                                    const SizedBox(height: AppSpacing.lg),
                                    _TeacherKpis(),
                                    const SizedBox(height: AppSpacing.xl),
                                    _ScheduleSection(
                                      isWeek: _scheduleWeek,
                                      onWeekTap: () => setState(() => _scheduleWeek = true),
                                      onMonthTap: () => setState(() => _scheduleWeek = false),
                                    ),
                                    const SizedBox(height: AppSpacing.xl),
                                    _RecentSessions(),
                                  ],
                                ),
                              ),
                              const SizedBox(width: AppSpacing.xl),
                              SizedBox(
                                width: 360,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.stretch,
                                  children: [
                                    _UpcomingTeacherCourses(),
                                    const SizedBox(height: AppSpacing.lg),
                                    _ProgressCard(),
                                  ],
                                ),
                              ),
                            ],
                          ),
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

class _ProUpsellCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.backgroundLightBlue.withValues(alpha: 0.5),
        borderRadius: AppTheme.borderRadiusMd,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'COMPTE PRO',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.5,
                ),
          ),
          const SizedBox(height: 4),
          Text(
            'Passez au niveau supérieur pour des rapports illimités.',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.textOnPrimary,
              ),
              child: const Text('S\'abonner'),
            ),
          ),
        ],
      ),
    );
  }
}

class _TeacherHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      color: AppColors.surface,
      child: Row(
        children: [
          const Spacer(),
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.notifications_outlined),
                onPressed: () {},
              ),
              Positioned(
                right: 8,
                top: 8,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: AppColors.error,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 16),
          CircleAvatar(
            radius: 24,
            backgroundColor: AppColors.backgroundBadge,
            child: Text(
              'S',
              style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'Sarah Miller',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
              ),
              Text(
                'Professeur Senior de Mathématiques',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TeacherWelcome extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Ravi de vous revoir, Sarah ! 👋',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
        ),
        const SizedBox(height: 4),
        Text(
          'Voici l\'actualité de vos élèves aujourd\'hui.',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }
}

class _TeacherKpis extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final count = constraints.maxWidth > 700 ? 3 : 1;
        return GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: count,
          mainAxisSpacing: AppSpacing.lg,
          crossAxisSpacing: AppSpacing.lg,
          childAspectRatio: 1.8,
          children: [
            _TeacherKpiCard(
              icon: Icons.access_time_rounded,
              iconColor: AppColors.primary,
              value: '42,5h',
              trend: '~+12% depuis le mois dernier',
              trendUp: true,
            ),
            _TeacherKpiCard(
              icon: Icons.star_rounded,
              iconColor: AppColors.success,
              value: '4,92',
              detail: 'Basé sur 128 avis',
            ),
            _TeacherKpiCard(
              value: '3 240,00 €',
              label: 'Revenus Mensuels',
              showChart: true,
            ),
          ],
        );
      },
    );
  }
}

class _TeacherKpiCard extends StatelessWidget {
  const _TeacherKpiCard({
    this.icon,
    this.iconColor,
    required this.value,
    this.trend,
    this.trendUp,
    this.detail,
    this.label,
    this.showChart = false,
  });

  final IconData? icon;
  final Color? iconColor;
  final String value;
  final String? trend;
  final bool? trendUp;
  final String? detail;
  final String? label;
  final bool showChart;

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
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (icon != null)
            Icon(icon, size: 28, color: iconColor ?? AppColors.primary),
          if (label != null) ...[
            const SizedBox(height: 4),
            Text(
              label!,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
          const SizedBox(height: 4),
          Text(
            value,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
          ),
          if (trend != null)
            Text(
              trend!,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: trendUp == true ? AppColors.success : AppColors.textSecondary,
                  ),
            ),
          if (detail != null)
            Text(
              detail!,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          if (showChart) ...[
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: ['LUN', 'MAR', 'MER', 'JEU', 'VEN', 'SAM', 'DIM']
                  .map((d) => Column(
                        children: [
                          Container(
                            width: 20,
                            height: 24,
                            margin: const EdgeInsets.only(bottom: 4),
                            decoration: BoxDecoration(
                              color: d == 'VEN'
                                  ? AppColors.primary
                                  : AppColors.backgroundInput,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                          Text(
                            d,
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  fontSize: 10,
                                ),
                          ),
                        ],
                      ))
                  .toList(),
            ),
          ],
        ],
      ),
    );
  }
}

class _ScheduleSection extends StatelessWidget {
  const _ScheduleSection({
    required this.isWeek,
    required this.onWeekTap,
    required this.onMonthTap,
  });

  final bool isWeek;
  final VoidCallback onWeekTap;
  final VoidCallback onMonthTap;

  static const _days = ['LUN 12', 'MAR 13', 'MER 14', 'JEU 15', 'VEN 16', 'SAM 17', 'DIM 18'];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Planning des cours',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
            ),
            Container(
              decoration: BoxDecoration(
                color: AppColors.backgroundInput,
                borderRadius: AppTheme.borderRadiusMd,
              ),
              child: Row(
                children: [
                  _SegmentButton(
                    label: 'Semaine',
                    selected: isWeek,
                    onTap: onWeekTap,
                  ),
                  _SegmentButton(
                    label: 'Mois',
                    selected: !isWeek,
                    onTap: onMonthTap,
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        Container(
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: AppTheme.borderRadiusLg,
            boxShadow: AppTheme.cardShadow,
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: List.generate(7, (i) {
                final day = _days[i];
                final isActive = i == 2;
                return Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: SizedBox(
                    width: 100,
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            color: isActive
                                ? AppColors.primary
                                : Colors.transparent,
                            borderRadius: AppTheme.borderRadiusSm,
                          ),
                          child: Text(
                            day,
                            style:
                                Theme.of(context).textTheme.bodySmall?.copyWith(
                                      fontWeight: FontWeight.w600,
                                      color: isActive
                                          ? AppColors.textOnPrimary
                                          : AppColors.textPrimary,
                                    ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        if (i == 0)
                          _ScheduleBlock(
                            time: '09:00',
                            title: 'Physique 101 - James',
                            isActive: false,
                          ),
                        if (i == 2) ...[
                          _ScheduleBlock(
                            time: '14:30',
                            title: 'Algèbre II - Mia',
                            isActive: true,
                          ),
                          const SizedBox(height: 4),
                          _ScheduleBlock(
                            time: '16:00',
                            title: 'Calcul - Alex',
                            isActive: true,
                          ),
                        ],
                        if (i == 3)
                          _ScheduleBlock(
                            time: '11:00',
                            title: 'Statistiques - Leo',
                            isActive: false,
                          ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ],
    );
  }
}

class _SegmentButton extends StatelessWidget {
  const _SegmentButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? AppColors.backgroundInput : Colors.transparent,
      borderRadius: AppTheme.borderRadiusSm,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppTheme.borderRadiusSm,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: selected ? AppColors.textPrimary : AppColors.textHint,
                  fontWeight: FontWeight.w500,
                ),
          ),
        ),
      ),
    );
  }
}

class _ScheduleBlock extends StatelessWidget {
  const _ScheduleBlock({
    required this.time,
    required this.title,
    required this.isActive,
  });

  final String time;
  final String title;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: isActive
            ? AppColors.primary
            : AppColors.backgroundLightBlue.withValues(alpha: 0.5),
        borderRadius: AppTheme.borderRadiusSm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            time,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: isActive ? AppColors.textOnPrimary : AppColors.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
          ),
          Text(
            title,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: isActive ? AppColors.textOnPrimary : AppColors.textPrimary,
                ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _UpcomingTeacherCourses extends StatelessWidget {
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
                'Prochains cours',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
              ),
              TextButton(
                onPressed: () {},
                child: const Text('Tout voir'),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          _TeacherUpcomingCard(
            name: 'Mia Thompson',
            subject: 'ALGÈBRE II • 2NDE',
            timeBadge: 'DANS 45 MIN',
            actionLabel: 'Rejoindre la classe',
          ),
          const SizedBox(height: AppSpacing.md),
          _TeacherUpcomingCard(
            name: 'Alex Rivera',
            subject: 'CALCUL • SUPÉRIEUR',
            time: '16:00',
            actionLabel: 'Voir les notes',
            actionSecondary: true,
          ),
          const SizedBox(height: AppSpacing.md),
          OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.add_rounded),
            label: const Text('Planifier un nouveau cours'),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.textSecondary,
              side: const BorderSide(color: AppColors.border, style: BorderStyle.solid),
            ),
          ),
        ],
      ),
    );
  }
}

class _TeacherUpcomingCard extends StatelessWidget {
  const _TeacherUpcomingCard({
    required this.name,
    required this.subject,
    this.timeBadge,
    this.time,
    required this.actionLabel,
    this.actionSecondary = false,
  });

  final String name;
  final String subject;
  final String? timeBadge;
  final String? time;
  final String actionLabel;
  final bool actionSecondary;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.backgroundPage,
        borderRadius: AppTheme.borderRadiusMd,
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: AppColors.backgroundBadge,
                child: Text(
                  name.isNotEmpty ? name[0] : '?',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(width: 12),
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
                      subject,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              if (timeBadge != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.backgroundLightBlue.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    timeBadge!,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                ),
              if (time != null)
                Text(
                  time!,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          SizedBox(
            width: double.infinity,
            child: actionSecondary
                ? OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.textPrimary,
                      side: const BorderSide(color: AppColors.border),
                    ),
                    child: Text(actionLabel),
                  )
                : ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: AppColors.textOnPrimary,
                    ),
                    child: Text(actionLabel),
                  ),
          ),
        ],
      ),
    );
  }
}

class _ProgressCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: const Color(0xFF1F2937),
        borderRadius: AppTheme.borderRadiusLg,
        boxShadow: AppTheme.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Progression de l\'objectif hebdomadaire',
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            '18/25 Heures enseignées',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
          ),
          const SizedBox(height: AppSpacing.md),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: 18 / 25,
              minHeight: 8,
              backgroundColor: Colors.white24,
              valueColor: const AlwaysStoppedAnimation(Color(0xFF60A5FA)),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Plus que 7 heures pour débloquer le badge \'Top Tuteur\' !',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.white70,
                ),
          ),
        ],
      ),
    );
  }
}

class _RecentSessions extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Sessions terminées récemment',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
            ),
            TextButton(
              onPressed: () {},
              child: Text(
                'Effacer l\'historique',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        Container(
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: AppTheme.borderRadiusLg,
            boxShadow: AppTheme.cardShadow,
          ),
          child: Row(
            children: [
              const Icon(
                Icons.check_circle_rounded,
                color: AppColors.success,
                size: 28,
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Session de Chimie avec Leo S.',
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                    ),
                    Text(
                      'Terminé hier • 1.5h • 45,00 € gagnés',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              TextButton(
                onPressed: () {},
                child: const Text('Saisir le progrès'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
