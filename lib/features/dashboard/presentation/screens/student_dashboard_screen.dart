import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/design_system/colors.dart';
import '../../../../core/design_system/spacing.dart';
import '../../../../core/design_system/theme.dart';
import '../widgets/app_sidebar.dart';

/// Tableau de bord élève : sidebar, KPIs, cours à venir, bannière, historique, colonne droite.
class StudentDashboardScreen extends StatefulWidget {
  const StudentDashboardScreen({super.key});

  @override
  State<StudentDashboardScreen> createState() => _StudentDashboardScreenState();
}

class _StudentDashboardScreenState extends State<StudentDashboardScreen> {
  int _navIndex = 0;
  int _historyTab = 0;

  @override
  Widget build(BuildContext context) {
    final narrow = MediaQuery.sizeOf(context).width < 1100;
    return Scaffold(
      backgroundColor: AppColors.backgroundPage,
      body: Row(
        children: [
          AppSidebar(
            items: const [
              SidebarItem(icon: Icons.dashboard_rounded, label: 'Tableau de Bord'),
              SidebarItem(icon: Icons.person_search_rounded, label: 'Trouver un Professeur'),
              SidebarItem(icon: Icons.calendar_month_rounded, label: 'Planning'),
              SidebarItem(icon: Icons.account_balance_wallet_rounded, label: 'Paiements & Portefeuille'),
              SidebarItem(icon: Icons.settings_rounded, label: 'Paramètres'),
            ],
            selectedIndex: _navIndex,
            onSelect: (i) => setState(() => _navIndex = i),
            helpTitle: 'Besoin d\'aide?',
            helpSubtitle: 'Obtenez du support pour vos cours',
            helpButtonLabel: 'Contacter le Support',
          ),
          Expanded(
            child: Column(
              children: [
                _DashboardHeader(userName: 'Alex Rivera', role: 'Compte Élève'),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: narrow
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              _WelcomeSection(),
                              const SizedBox(height: AppSpacing.lg),
                              _KpiCards(),
                              const SizedBox(height: AppSpacing.xl),
                              _UpcomingCourses(),
                              const SizedBox(height: AppSpacing.xl),
                              _Banner(),
                              const SizedBox(height: AppSpacing.xl),
                              _HistorySection(
                                selectedTab: _historyTab,
                                onTabChanged: (i) =>
                                    setState(() => _historyTab = i),
                              ),
                              const SizedBox(height: AppSpacing.xl),
                              _RightSidebarContent(),
                            ],
                          )
                        : Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                flex: 3,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.stretch,
                                  children: [
                                    _WelcomeSection(),
                                    const SizedBox(height: AppSpacing.lg),
                                    _KpiCards(),
                                    const SizedBox(height: AppSpacing.xl),
                                    _UpcomingCourses(),
                                    const SizedBox(height: AppSpacing.xl),
                                    _Banner(),
                                    const SizedBox(height: AppSpacing.xl),
                                    _HistorySection(
                                      selectedTab: _historyTab,
                                      onTabChanged: (i) =>
                                          setState(() => _historyTab = i),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: AppSpacing.xl),
                              SizedBox(
                                width: 320,
                                child: _RightSidebarContent(),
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

class _DashboardHeader extends StatelessWidget {
  const _DashboardHeader({
    required this.userName,
    required this.role,
  });

  final String userName;
  final String role;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      color: AppColors.surface,
      child: Row(
        children: [
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Rechercher des professeurs ou matières...',
                prefixIcon: const Icon(Icons.search_rounded, size: 22),
                filled: true,
                fillColor: AppColors.backgroundInput,
                border: OutlineInputBorder(
                  borderRadius: AppTheme.borderRadiusMd,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {},
          ),
          const SizedBox(width: 16),
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    userName,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                  ),
                  Text(
                    role,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
              const SizedBox(width: 12),
              CircleAvatar(
                radius: 22,
                backgroundColor: AppColors.backgroundBadge,
                child: Text(
                  userName.isNotEmpty ? userName[0] : '?',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _WelcomeSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Bonjour, Alex! 👋',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
        ),
        const SizedBox(height: 4),
        Text(
          'Vous avez 2 cours prévus aujourd\'hui.',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }
}

class _KpiCards extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final count = constraints.maxWidth > 700 ? 4 : 2;
        return GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: count,
          mainAxisSpacing: AppSpacing.lg,
          crossAxisSpacing: AppSpacing.lg,
          childAspectRatio: 1.5,
          children: const [
            _KpiCard(
              icon: Icons.menu_book_rounded,
              iconColor: AppColors.primary,
              value: '42',
              label: 'Total des Cours',
            ),
            _KpiCard(
              icon: Icons.calendar_today_rounded,
              iconColor: AppColors.success,
              value: '5',
              label: 'À venir cette semaine',
            ),
            _KpiCard(
              icon: Icons.access_time_rounded,
              iconColor: AppColors.warning,
              value: '128h',
              label: 'Heures Étudiées',
            ),
            _KpiCard(
              icon: Icons.account_balance_wallet_rounded,
              iconColor: Color(0xFF7C3AED),
              value: '120,00 €',
              label: 'Solde Portefeuille',
            ),
          ],
        );
      },
    );
  }
}

class _KpiCard extends StatelessWidget {
  const _KpiCard({
    required this.icon,
    required this.iconColor,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final Color iconColor;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppTheme.borderRadiusLg,
        boxShadow: AppTheme.cardShadow,
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: iconColor.withValues(alpha: 0.15),
            child: Icon(icon, color: iconColor, size: 28),
          ),
          const SizedBox(width: AppSpacing.lg),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                ),
                Text(
                  label,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _UpcomingCourses extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Cours à venir',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
            ),
            TextButton(
              onPressed: () => context.push('/bookings'),
              child: const Text('Voir tout'),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        const _CourseCard(
          title: 'Mathématiques Avancées',
          teacher: 'Prof. Sarah Jenkins',
          badge: 'Analyse',
          duration: '60 min',
          date: 'Aujourd\'hui, 14:00',
          location: 'Salle en ligne',
          isOnline: true,
          actionLabel: 'Rejoindre',
        ),
        const SizedBox(height: AppSpacing.md),
        const _CourseCard(
          title: 'Littérature Anglaise',
          teacher: 'Dr. Michael Chen',
          badge: 'Écriture Créative',
          duration: '45 min',
          date: 'Demain, 10:30',
          location: 'En personne',
          isOnline: false,
          actionLabel: 'CONFIRMÉ',
          actionIsBadge: true,
        ),
      ],
    );
  }
}

class _CourseCard extends StatelessWidget {
  const _CourseCard({
    required this.title,
    required this.teacher,
    required this.badge,
    required this.duration,
    required this.date,
    required this.location,
    required this.isOnline,
    required this.actionLabel,
    this.actionIsBadge = false,
  });

  final String title;
  final String teacher;
  final String badge;
  final String duration;
  final String date;
  final String location;
  final bool isOnline;
  final String actionLabel;
  final bool actionIsBadge;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppTheme.borderRadiusLg,
        boxShadow: AppTheme.cardShadow,
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: AppColors.backgroundBadge,
            child: Text(
              teacher.isNotEmpty ? teacher[0] : '?',
              style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.lg),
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
                  'avec $teacher',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: AppSpacing.sm),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.backgroundBadge,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    badge,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  '$duration • $date',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                Row(
                  children: [
                    Icon(
                      isOnline ? Icons.videocam_rounded : Icons.location_on_rounded,
                      size: 16,
                      color: AppColors.textSecondary,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      location,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (actionIsBadge)
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md, vertical: AppSpacing.sm),
              decoration: BoxDecoration(
                color: AppColors.successLight,
                borderRadius: AppTheme.borderRadiusSm,
              ),
              child: Text(
                actionLabel,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.success,
                      fontWeight: FontWeight.w700,
                    ),
              ),
            )
          else
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.textOnPrimary,
              ),
              child: Text(actionLabel),
            ),
        ],
      ),
    );
  }
}

class _Banner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: AppTheme.borderRadiusLg,
        boxShadow: AppTheme.cardShadow,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Envie d\'apprendre quelque chose de nouveau ?',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  'Explorez notre communauté de plus de 500+ professeurs certifiés dans 40+ matières.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.white70,
                      ),
                ),
                const SizedBox(height: AppSpacing.lg),
                OutlinedButton.icon(
                  onPressed: () => context.push('/teachers'),
                  icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                  label: const Text('Trouver un Professeur'),
                  style: OutlinedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AppColors.primary,
                    side: BorderSide.none,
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

class _HistorySection extends StatelessWidget {
  const _HistorySection({
    required this.selectedTab,
    required this.onTabChanged,
  });

  final int selectedTab;
  final ValueChanged<int> onTabChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Historique des réservations',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
        ),
        const SizedBox(height: AppSpacing.md),
        Row(
          children: [
            _HistoryTab(label: 'Tous', selected: selectedTab == 0, onTap: () => onTabChanged(0)),
            _HistoryTab(label: 'Terminés', selected: selectedTab == 1, onTap: () => onTabChanged(1)),
            _HistoryTab(label: 'Annulés', selected: selectedTab == 2, onTap: () => onTabChanged(2)),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: AppTheme.borderRadiusLg,
            boxShadow: AppTheme.cardShadow,
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              columns: const [
                DataColumn(label: Text('ID COURS')),
                DataColumn(label: Text('MATIÈRE & PROFESSEUR')),
                DataColumn(label: Text('DATE')),
                DataColumn(label: Text('MONTANT')),
                DataColumn(label: Text('STATUT')),
                DataColumn(label: Text('ACTION')),
              ],
              rows: [
                DataRow(
                  cells: [
                    const DataCell(Text('#EH-82910')),
                    const DataCell(Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Mathématiques Avancées',
                            style: TextStyle(fontWeight: FontWeight.w700)),
                        Text('Prof. Sarah Jenkins'),
                      ],
                    )),
                    const DataCell(Text('18 oct. 2023')),
                    const DataCell(Text('30,00 €', style: TextStyle(fontWeight: FontWeight.w700))),
                    DataCell(
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.successLight,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          'TERMINÉ',
                          style: TextStyle(
                            color: AppColors.success,
                            fontWeight: FontWeight.w700,
                            fontSize: 11,
                          ),
                        ),
                      ),
                    ),
                    const DataCell(Text('Réserver encore', style: TextStyle(color: AppColors.primary))),
                  ],
                ),
                DataRow(
                  cells: [
                    const DataCell(Text('#EH-82909')),
                    const DataCell(Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Physique', style: TextStyle(fontWeight: FontWeight.w700)),
                        Text('Dr. Chen'),
                      ],
                    )),
                    const DataCell(Text('15 oct. 2023')),
                    const DataCell(Text('25,00 €', style: TextStyle(fontWeight: FontWeight.w700))),
                    DataCell(
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.errorLight,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          'ANNULÉ',
                          style: TextStyle(
                            color: AppColors.error,
                            fontWeight: FontWeight.w700,
                            fontSize: 11,
                          ),
                        ),
                      ),
                    ),
                    const DataCell(Text('Voir Raison', style: TextStyle(color: AppColors.primary))),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _HistoryTab extends StatelessWidget {
  const _HistoryTab({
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
      padding: const EdgeInsets.only(right: 8),
      child: Material(
        color: selected ? AppColors.primary : AppColors.surface,
        borderRadius: AppTheme.borderRadiusSm,
        child: InkWell(
          onTap: onTap,
          borderRadius: AppTheme.borderRadiusSm,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: selected ? AppColors.textOnPrimary : AppColors.textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RightSidebarContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _SidebarCard(
          title: 'Paiements Récents',
          icon: Icons.receipt_long_rounded,
          child: Column(
            children: [
              _PaymentItem(
                label: 'Recharge Portefeuille',
                date: '20 oct.',
                amount: '+50,00 €',
                amountColor: AppColors.success,
                status: 'SUCCÈS',
              ),
              _PaymentItem(
                label: 'Session Maths',
                date: '18 oct.',
                amount: '-25,00 €',
                status: 'PAYÉ',
              ),
              _PaymentItem(
                label: 'Session Physique',
                date: '15 oct.',
                amount: '-30,00 €',
                status: 'EN ATTENTE',
                statusColor: AppColors.warning,
              ),
              TextButton(
                onPressed: () {},
                child: const Text('VOIR TOUTE L\'ACTIVITÉ'),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        _SidebarCard(
          title: 'Mes Professeurs',
          icon: Icons.favorite_rounded,
          iconColor: AppColors.error,
          child: Column(
            children: [
              _TeacherListItem(
                name: 'Sarah Jenkins',
                specialty: 'Mathématiques',
              ),
              _TeacherListItem(
                name: 'Michael Chen',
                specialty: 'Physique',
              ),
              OutlinedButton.icon(
                onPressed: () => context.push('/teachers'),
                icon: const Icon(Icons.add_rounded, size: 18),
                label: const Text('Ajouter un Professeur'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.primary,
                  side: const BorderSide(color: AppColors.border),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SidebarCard extends StatelessWidget {
  const _SidebarCard({
    required this.title,
    required this.icon,
    required this.child,
    this.iconColor,
  });

  final String title;
  final IconData icon;
  final Color? iconColor;
  final Widget child;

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
            children: [
              Icon(icon, size: 22, color: iconColor ?? AppColors.textSecondary),
              const SizedBox(width: AppSpacing.sm),
              Text(
                title,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          child,
        ],
      ),
    );
  }
}

class _PaymentItem extends StatelessWidget {
  const _PaymentItem({
    required this.label,
    required this.date,
    required this.amount,
    this.status,
    this.amountColor,
    this.statusColor,
  });

  final String label;
  final String date;
  final String amount;
  final String? status;
  final Color? amountColor;
  final Color? statusColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: amountColor != null
                ? AppColors.successLight
                : AppColors.backgroundInput,
            child: Icon(
              amountColor != null ? Icons.add_rounded : Icons.school_rounded,
              size: 20,
              color: amountColor ?? AppColors.textSecondary,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                        color: AppColors.textPrimary,
                      ),
                ),
                if (status != null)
                  Text(
                    status!,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: statusColor ?? AppColors.success,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                date,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              Text(
                amount,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: amountColor ?? AppColors.textPrimary,
                    ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TeacherListItem extends StatelessWidget {
  const _TeacherListItem({
    required this.name,
    required this.specialty,
  });

  final String name;
  final String specialty;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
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
                  specialty,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.calendar_today_rounded),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}
