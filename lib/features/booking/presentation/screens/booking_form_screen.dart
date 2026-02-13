import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../shared/widgets/custom_button.dart';
import '../../../teachers/domain/entities/teacher_entity.dart';
import '../../../teachers/presentation/providers/teacher_detail_provider.dart';
import '../providers/booking_controller.dart';

class BookingFormScreen extends ConsumerStatefulWidget {
  const BookingFormScreen({
    super.key,
    required this.teacherId,
    this.initialDate,
  });

  final String teacherId;
  final DateTime? initialDate;

  @override
  ConsumerState<BookingFormScreen> createState() => _BookingFormScreenState();
}

class _BookingFormScreenState extends ConsumerState<BookingFormScreen> {
  late DateTime _selectedDate;
  late int _selectedHour;

  @override
  void initState() {
    super.initState();
    final initial = widget.initialDate ?? DateTime.now().add(const Duration(days: 1));
    _selectedDate = DateTime(initial.year, initial.month, initial.day);
    _selectedHour = widget.initialDate?.hour ?? 10;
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
              content: Text('Réservation envoyée !'),
              backgroundColor: Colors.green,
            ),
          );
          context.push('/bookings');
        },
        error: (e, _) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Erreur: $e'),
              backgroundColor: Colors.red,
            ),
          );
        },
      );
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('Réserver un cours'),
      ),
      body: teacherAsync.when(
        data: (teacher) => _BookingFormContent(
          teacher: teacher,
          selectedDate: _selectedDate,
          selectedHour: _selectedHour,
          onDateChanged: (d) => setState(() => _selectedDate = d),
          onHourChanged: (h) => setState(() => _selectedHour = h),
          onConfirm: () {
            final scheduledAt = DateTime(
              _selectedDate.year,
              _selectedDate.month,
              _selectedDate.day,
              _selectedHour,
            );
            ref.read(bookingControllerProvider.notifier).bookLesson(
                  teacherId: widget.teacherId,
                  date: scheduledAt,
                );
          },
          isLoading: bookingState.isLoading,
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Erreur: $e'),
              const SizedBox(height: 16),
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

class _BookingFormContent extends StatelessWidget {
  const _BookingFormContent({
    required this.teacher,
    required this.selectedDate,
    required this.selectedHour,
    required this.onDateChanged,
    required this.onHourChanged,
    required this.onConfirm,
    required this.isLoading,
  });

  final TeacherEntity teacher;
  final DateTime selectedDate;
  final int selectedHour;
  final ValueChanged<DateTime> onDateChanged;
  final ValueChanged<int> onHourChanged;
  final VoidCallback onConfirm;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Card(
            child: ListTile(
              title: Text(teacher.fullName),
              subtitle: Text('${teacher.hourlyRate} GNF / heure'),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Date',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          _DatePickerField(
            value: selectedDate,
            onChanged: onDateChanged,
          ),
          const SizedBox(height: 20),
          Text(
            'Heure',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          _HourSelector(
            value: selectedHour,
            onChanged: onHourChanged,
          ),
          const SizedBox(height: 32),
          CustomButton(
            text: 'Confirmer la réservation',
            onPressed: onConfirm,
            isLoading: isLoading,
          ),
        ],
      ),
    );
  }
}

class _DatePickerField extends StatelessWidget {
  const _DatePickerField({
    required this.value,
    required this.onChanged,
  });

  final DateTime value;
  final ValueChanged<DateTime> onChanged;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: () async {
        final picked = await showDatePicker(
          context: context,
          initialDate: value,
          firstDate: DateTime.now(),
          lastDate: DateTime.now().add(const Duration(days: 365)),
        );
        if (picked != null) onChanged(picked);
      },
      icon: const Icon(Icons.calendar_today),
      label: Text(
        '${value.day}/${value.month}/${value.year}',
      ),
    );
  }
}

class _HourSelector extends StatelessWidget {
  const _HourSelector({
    required this.value,
    required this.onChanged,
  });

  final int value;
  final ValueChanged<int> onChanged;

  static const List<int> _hours = [8, 9, 10, 11, 14, 15, 16, 17, 18];

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: _hours
          .map((h) => ChoiceChip(
                label: Text('$h:00'),
                selected: value == h,
                onSelected: (_) => onChanged(h),
              ))
          .toList(),
    );
  }
}
