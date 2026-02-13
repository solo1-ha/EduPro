import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/design_system/colors.dart';
import '../../../../core/design_system/spacing.dart';
import '../../../../core/design_system/theme.dart';
import '../../../../core/design_system/widgets/app_badge.dart';
import '../../../../core/design_system/widgets/primary_button.dart';
import '../../../teachers/domain/entities/teacher_entity.dart';
import '../../../teachers/presentation/providers/teacher_detail_provider.dart';
import '../providers/booking_controller.dart';

/// Page Réservation type maquette : infos prof, date/heure, message, paiement, récap sticky.
class ReservationScreen extends ConsumerStatefulWidget {
  const ReservationScreen({
    super.key,
    required this.teacherId,
    this.initialDate,
  });

  final String teacherId;
  final DateTime? initialDate;

  @override
  ConsumerState<ReservationScreen> createState() => _ReservationScreenState();
}

class _ReservationScreenState extends ConsumerState<ReservationScreen> {
  late DateTime _displayMonth;
  DateTime? _selectedDate;
  String? _selectedSlot;
  final _messageController = TextEditingController();
  bool _paymentMobileMoney = true;
  final _phoneController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final now = widget.initialDate ?? DateTime.now();
    _displayMonth = DateTime(now.year, now.month);
    _selectedDate = DateTime(now.year, now.month, now.day);
    _selectedSlot = '09:00';
  }

  @override
  void dispose() {
    _messageController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final teacherAsync = ref.watch(teacherDetailProvider(widget.teacherId));
    final bookingState = ref.watch(bookingControllerProvider);

    ref.listen(bookingControllerProvider, (prev, next) {
      next.whenOrNull(
        data: (_) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Réservation enregistrée !'),
              backgroundColor: AppColors.success,
            ),
          );
          context.push('/bookings');
        },
        error: (e, _) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Erreur: $e'),
              backgroundColor: AppColors.error,
            ),
          );
        },
      );
    });

    return Scaffold(
      backgroundColor: AppColors.backgroundPage,
      body: Column(
        children: [
          _ReservationHeader(),
          Expanded(
            child: teacherAsync.when(
              data: (teacher) => _ReservationBody(
                teacher: teacher,
                displayMonth: _displayMonth,
                selectedDate: _selectedDate,
                selectedSlot: _selectedSlot,
                onMonthChanged: (m) => setState(() => _displayMonth = m),
                onDateSelected: (d) => setState(() => _selectedDate = d),
                onSlotSelected: (s) => setState(() => _selectedSlot = s),
                messageController: _messageController,
                paymentMobileMoney: _paymentMobileMoney,
                onPaymentMethodChanged: (v) =>
                    setState(() => _paymentMobileMoney = v),
                phoneController: _phoneController,
                onConfirm: () => _confirm(teacher),
                isLoading: bookingState.isLoading,
              ),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('Erreur: $e')),
            ),
          ),
        ],
      ),
    );
  }

  void _confirm(TeacherEntity teacher) {
    if (_selectedDate == null || _selectedSlot == null) return;
    final parts = _selectedSlot!.split(':');
    final hour = int.tryParse(parts[0]) ?? 9;
    final scheduledAt = DateTime(
      _selectedDate!.year,
      _selectedDate!.month,
      _selectedDate!.day,
      hour,
    );
    ref.read(bookingControllerProvider.notifier).bookLesson(
          teacherId: teacher.id,
          date: scheduledAt,
        );
  }
}

class _ReservationHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surface,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => GoRouter.of(context).go('/'),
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
          const Spacer(),
          TextButton(
            onPressed: () {},
            child: Text(
              'Centre d\'aide',
              style: TextStyle(color: AppColors.textSecondary),
            ),
          ),
          const SizedBox(width: 16),
          CircleAvatar(
            radius: 20,
            backgroundColor: AppColors.backgroundBadge,
            child: Text(
              'U',
              style: TextStyle(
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

class _ReservationBody extends StatelessWidget {
  const _ReservationBody({
    required this.teacher,
    required this.displayMonth,
    required this.selectedDate,
    required this.selectedSlot,
    required this.onMonthChanged,
    required this.onDateSelected,
    required this.onSlotSelected,
    required this.messageController,
    required this.paymentMobileMoney,
    required this.onPaymentMethodChanged,
    required this.phoneController,
    required this.onConfirm,
    required this.isLoading,
  });

  final TeacherEntity teacher;
  final DateTime displayMonth;
  final DateTime? selectedDate;
  final String? selectedSlot;
  final ValueChanged<DateTime> onMonthChanged;
  final ValueChanged<DateTime> onDateSelected;
  final ValueChanged<String> onSlotSelected;
  final TextEditingController messageController;
  final bool paymentMobileMoney;
  final ValueChanged<bool> onPaymentMethodChanged;
  final TextEditingController phoneController;
  final VoidCallback onConfirm;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final narrow = MediaQuery.sizeOf(context).width < 1000;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: narrow
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _TeacherReservationCard(teacher: teacher),
                const SizedBox(height: AppSpacing.lg),
                _DateTimeCard(
                  displayMonth: displayMonth,
                  selectedDate: selectedDate,
                  selectedSlot: selectedSlot,
                  onMonthChanged: onMonthChanged,
                  onDateSelected: onDateSelected,
                  onSlotSelected: onSlotSelected,
                ),
                const SizedBox(height: AppSpacing.lg),
                _MessageCard(controller: messageController),
                const SizedBox(height: AppSpacing.lg),
                _PaymentCard(
                  paymentMobileMoney: paymentMobileMoney,
                  onPaymentMethodChanged: onPaymentMethodChanged,
                  phoneController: phoneController,
                ),
                const SizedBox(height: AppSpacing.xl),
                _RecapSidebar(
                  teacher: teacher,
                  selectedDate: selectedDate,
                  selectedSlot: selectedSlot,
                  onConfirm: onConfirm,
                  isLoading: isLoading,
                ),
              ],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _TeacherReservationCard(teacher: teacher),
                      const SizedBox(height: AppSpacing.lg),
                      _DateTimeCard(
                        displayMonth: displayMonth,
                        selectedDate: selectedDate,
                        selectedSlot: selectedSlot,
                        onMonthChanged: onMonthChanged,
                        onDateSelected: onDateSelected,
                        onSlotSelected: onSlotSelected,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      _MessageCard(controller: messageController),
                      const SizedBox(height: AppSpacing.lg),
                      _PaymentCard(
                        paymentMobileMoney: paymentMobileMoney,
                        onPaymentMethodChanged: onPaymentMethodChanged,
                        phoneController: phoneController,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.xl),
                SizedBox(
                  width: 380,
                  child: _RecapSidebar(
                    teacher: teacher,
                    selectedDate: selectedDate,
                    selectedSlot: selectedSlot,
                    onConfirm: onConfirm,
                    isLoading: isLoading,
                  ),
                ),
              ],
            ),
    );
  }
}

class _TeacherReservationCard extends StatelessWidget {
  const _TeacherReservationCard({required this.teacher});

  final TeacherEntity teacher;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.backgroundInput,
        borderRadius: AppTheme.borderRadiusLg,
        boxShadow: AppTheme.cardShadow,
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 32,
            backgroundColor: AppColors.surface,
            child: Text(
              teacher.fullName.isNotEmpty
                  ? teacher.fullName[0].toUpperCase()
                  : '?',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
            ),
          ),
          const SizedBox(width: AppSpacing.lg),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const AppBadge(
                      label: 'Mathématiques',
                      uppercase: true,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Icon(Icons.star_rounded,
                        color: AppColors.ratingStar, size: 18),
                    const SizedBox(width: 4),
                    Text(
                      '${teacher.rating} (124 avis)',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.ratingStar,
                          ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Réservation avec ${teacher.fullName}',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                ),
                Text(
                  'Expert en Algèbre & Calcul • 5 ans d\'expérience',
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

class _DateTimeCard extends StatelessWidget {
  const _DateTimeCard({
    required this.displayMonth,
    required this.selectedDate,
    required this.selectedSlot,
    required this.onMonthChanged,
    required this.onDateSelected,
    required this.onSlotSelected,
  });

  final DateTime displayMonth;
  final DateTime? selectedDate;
  final String? selectedSlot;
  final ValueChanged<DateTime> onMonthChanged;
  final ValueChanged<DateTime> onDateSelected;
  final ValueChanged<String> onSlotSelected;

  static const _weekDays = ['L', 'M', 'M', 'J', 'V', 'S', 'D'];

  @override
  Widget build(BuildContext context) {
    final monthName = DateFormat('MMMM yyyy', 'fr').format(displayMonth);
    final first = DateTime(displayMonth.year, displayMonth.month, 1);
    final last = DateTime(displayMonth.year, displayMonth.month + 1, 0);
    final startWeekday = first.weekday - 1;
    final daysInMonth = last.day;
    final prevMonth = DateTime(displayMonth.year, displayMonth.month - 1);
    final nextMonth = DateTime(displayMonth.year, displayMonth.month + 1);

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
              Icon(Icons.calendar_today_rounded,
                  color: AppColors.primary, size: 22),
              const SizedBox(width: AppSpacing.sm),
              Text(
                'Sélectionner date et heure',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                monthName,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.textSecondary,
                    ),
              ),
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.chevron_left_rounded),
                    onPressed: () => onMonthChanged(prevMonth),
                  ),
                  IconButton(
                    icon: const Icon(Icons.chevron_right_rounded),
                    onPressed: () => onMonthChanged(nextMonth),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 7,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            childAspectRatio: 1.2,
            children: [
              ..._weekDays.map((d) => Center(
                    child: Text(
                      d,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  )),
              ...List.generate(startWeekday, (_) => const SizedBox.shrink()),
              ...List.generate(daysInMonth, (i) {
                final day = i + 1;
                final date = DateTime(
                    displayMonth.year, displayMonth.month, day);
                final isSelected = selectedDate != null &&
                    selectedDate!.year == date.year &&
                    selectedDate!.month == date.month &&
                    selectedDate!.day == date.day;
                final isPast =
                    date.isBefore(DateTime.now().subtract(const Duration(days: 1)));
                return Material(
                  color: isSelected
                      ? AppColors.primary
                      : (isPast
                          ? AppColors.backgroundInput
                          : AppColors.surface),
                  borderRadius: AppTheme.borderRadiusSm,
                  child: InkWell(
                    onTap: isPast
                        ? null
                        : () => onDateSelected(date),
                    borderRadius: AppTheme.borderRadiusSm,
                    child: Center(
                      child: Text(
                        '$day',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: isSelected
                                  ? AppColors.textOnPrimary
                                  : (isPast
                                      ? AppColors.textHint
                                      : AppColors.textPrimary),
                              fontWeight:
                                  isSelected ? FontWeight.w700 : FontWeight.w400,
                            ),
                      ),
                    ),
                  ),
                );
              }),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
          Text(
            'Créneaux disponibles',
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
          ),
          if (selectedDate != null)
            Text(
              DateFormat('EEEE d MMM.', 'fr').format(selectedDate!),
              style: Theme.of(context).textTheme.bodySmall,
            ),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: List.generate(_slots.length, (i) {
              final slot = _slots[i];
              final available = _slotAvailable[i];
              final selected = selectedSlot == slot;
              return Material(
                color: selected
                    ? AppColors.primary
                    : (available
                        ? AppColors.surface
                        : AppColors.backgroundInput),
                borderRadius: AppTheme.borderRadiusSm,
                child: InkWell(
                  onTap: available ? () => onSlotSelected(slot) : null,
                  borderRadius: AppTheme.borderRadiusSm,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.lg,
                        vertical: AppSpacing.md),
                    decoration: BoxDecoration(
                      borderRadius: AppTheme.borderRadiusSm,
                      border: Border.all(
                        color: selected
                            ? AppColors.primary
                            : AppColors.border,
                      ),
                    ),
                    child: Text(
                      slot,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: selected
                                ? AppColors.textOnPrimary
                                : (available
                                    ? AppColors.primary
                                    : AppColors.textHint),
                            fontWeight:
                                selected ? FontWeight.w600 : FontWeight.w400,
                          ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  static const _slots = [
    '09:00',
    '10:30',
    '13:00',
    '14:30',
    '16:00',
    '17:30',
  ];
  static const _slotAvailable = [
    true,
    false,
    true,
    false,
    true,
    false,
  ];
}

class _MessageCard extends StatelessWidget {
  const _MessageCard({required this.controller});

  final TextEditingController controller;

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
              Icon(Icons.chat_bubble_outline_rounded,
                  color: AppColors.primary, size: 22),
              const SizedBox(width: AppSpacing.sm),
              Text(
                'Message pour l\'enseignant',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          TextField(
            controller: controller,
            maxLines: 4,
            decoration: InputDecoration(
              hintText:
                  'Bonjour ! Je rencontre des difficultés avec les équations du second degré...',
              filled: true,
              fillColor: AppColors.backgroundInput,
              border: OutlineInputBorder(
                borderRadius: AppTheme.borderRadiusMd,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Optionnel : Indiquez à l\'enseignant sur quoi vous souhaitez travailler.',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}

class _PaymentCard extends StatelessWidget {
  const _PaymentCard({
    required this.paymentMobileMoney,
    required this.onPaymentMethodChanged,
    required this.phoneController,
  });

  final bool paymentMobileMoney;
  final ValueChanged<bool> onPaymentMethodChanged;
  final TextEditingController phoneController;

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
              Icon(Icons.credit_card_rounded,
                  color: AppColors.primary, size: 22),
              const SizedBox(width: AppSpacing.sm),
              Text(
                'Paiement Mobile Money / CinetPay',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Row(
            children: [
              Expanded(
                child: _PaymentMethodTile(
                  title: 'Mobile Money',
                  subtitle: 'Orange, MTN, Moov',
                  icon: Icons.phone_android_rounded,
                  selected: paymentMobileMoney,
                  onTap: () => onPaymentMethodChanged(true),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: _PaymentMethodTile(
                  title: 'CinetPay',
                  subtitle: 'Carte & Portefeuilles numériques',
                  icon: Icons.credit_card_rounded,
                  selected: !paymentMobileMoney,
                  onTap: () => onPaymentMethodChanged(false),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            'Numéro Mobile',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                  color: AppColors.textPrimary,
                ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md, vertical: AppSpacing.md),
                decoration: BoxDecoration(
                  color: AppColors.backgroundInput,
                  borderRadius: AppTheme.borderRadiusMd,
                  border: Border.all(color: AppColors.border),
                ),
                child: Text(
                  '+225',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: TextField(
                  controller: phoneController,
                  decoration: InputDecoration(
                    hintText: '07 00 00 00 00',
                    filled: true,
                    fillColor: AppColors.backgroundInput,
                    border: OutlineInputBorder(
                      borderRadius: AppTheme.borderRadiusMd,
                    ),
                  ),
                  keyboardType: TextInputType.phone,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Entrez votre numéro pour recevoir la demande de paiement sur votre téléphone.',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}

class _PaymentMethodTile extends StatelessWidget {
  const _PaymentMethodTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: AppTheme.borderRadiusMd,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppTheme.borderRadiusMd,
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            borderRadius: AppTheme.borderRadiusMd,
            border: Border.all(
              color: selected ? AppColors.primary : AppColors.border,
              width: selected ? 2 : 1,
            ),
          ),
          child: Stack(
            children: [
              Row(
                children: [
                  Icon(icon, size: 28, color: AppColors.primary),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style:
                              Theme.of(context).textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.textPrimary,
                                  ),
                        ),
                        Text(
                          subtitle,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              if (selected)
                Positioned(
                  top: 0,
                  right: 0,
                  child: Icon(Icons.check_circle_rounded,
                      color: AppColors.primary, size: 24),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RecapSidebar extends StatelessWidget {
  const _RecapSidebar({
    required this.teacher,
    required this.selectedDate,
    required this.selectedSlot,
    required this.onConfirm,
    required this.isLoading,
  });

  final TeacherEntity teacher;
  final DateTime? selectedDate;
  final String? selectedSlot;
  final VoidCallback onConfirm;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    const hourlyRate = 15000;
    const serviceFee = 1500;
    const total = hourlyRate + serviceFee;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppTheme.borderRadiusLg,
        boxShadow: AppTheme.cardShadow,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg, vertical: AppSpacing.md),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(AppTheme.radiusLg),
              ),
            ),
            child: Text(
              'Récapitulatif',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.textOnPrimary,
                  ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'COURS',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.textHint,
                        letterSpacing: 0.5,
                        fontWeight: FontWeight.w600,
                      ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '1 Heure Mathématiques',
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                    ),
                    Text(
                      '$hourlyRate CFA',
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),
                Text(
                  'PLANIFICATION',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.textHint,
                        letterSpacing: 0.5,
                        fontWeight: FontWeight.w600,
                      ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  selectedDate != null && selectedSlot != null
                      ? '${DateFormat('EEEE d MMM. yyyy', 'fr').format(selectedDate!)}\n$selectedSlot — ${_endTime(selectedSlot!)}'
                      : '—',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.textPrimary,
                      ),
                ),
                const SizedBox(height: AppSpacing.lg),
                _RecapRow(label: 'Tarif horaire', value: '$hourlyRate CFA'),
                _RecapRow(label: 'Frais de service', value: '$serviceFee CFA'),
                const Divider(height: AppSpacing.lg),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Total',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                    ),
                    Text(
                      '$total CFA',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary,
                          ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xl),
                PrimaryButton(
                  label: 'Confirmer et payer',
                  trailingIcon: true,
                  icon: Icons.arrow_forward_rounded,
                  onPressed: onConfirm,
                  isLoading: isLoading,
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  'En cliquant sur confirmer, vous acceptez les Conditions d\'utilisation et la Politique d\'annulation d\'EduPro.',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.textHint,
                      ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.lock_rounded,
                        size: 14, color: AppColors.textHint),
                    const SizedBox(width: 4),
                    Text(
                      'PAIEMENT SÉCURISÉ',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.textHint,
                            letterSpacing: 0.5,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static String _endTime(String start) {
    final parts = start.split(':');
    var h = int.tryParse(parts[0]) ?? 9;
    h += 1;
    return '${h.toString().padLeft(2, '0')}:00';
  }
}

class _RecapRow extends StatelessWidget {
  const _RecapRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          Text(
            value,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textPrimary,
                ),
          ),
        ],
      ),
    );
  }
}
