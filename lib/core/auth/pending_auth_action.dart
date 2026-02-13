import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Type of protected action the user tried to perform while unauthenticated.
enum PendingActionType {
  book,
  message,
  pay,
  review,
}

/// Represents an action that requires auth. Stored when a guest clicks
/// "Réserver" / "Envoyer message" etc. After login, we redirect to complete it.
class PendingAuthAction {
  final PendingActionType type;
  final String teacherId;
  final DateTime? scheduledAt;
  final String? teacherName;

  const PendingAuthAction({
    required this.type,
    required this.teacherId,
    this.scheduledAt,
    this.teacherName,
  });

  String get bookingPath => '/book/$teacherId';
}

/// Holds the pending action until user completes auth. Cleared after redirect.
final pendingAuthActionProvider =
    StateNotifierProvider<PendingAuthActionNotifier, PendingAuthAction?>(
  (ref) => PendingAuthActionNotifier(),
);

class PendingAuthActionNotifier extends StateNotifier<PendingAuthAction?> {
  PendingAuthActionNotifier() : super(null);

  void setPendingBooking({
    required String teacherId,
    DateTime? scheduledAt,
    String? teacherName,
  }) {
    state = PendingAuthAction(
      type: PendingActionType.book,
      teacherId: teacherId,
      scheduledAt: scheduledAt,
      teacherName: teacherName,
    );
  }

  void setPendingMessage({required String teacherId}) {
    state = PendingAuthAction(
      type: PendingActionType.message,
      teacherId: teacherId,
    );
  }

  void clear() {
    state = null;
  }

  bool get hasPending => state != null;
}
