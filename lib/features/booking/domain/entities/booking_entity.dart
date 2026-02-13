enum BookingStatus {
  pending,
  confirmed,
  completed,
  cancelled;

  factory BookingStatus.fromString(String status) {
    return BookingStatus.values.firstWhere(
      (e) => e.name == status,
      orElse: () => BookingStatus.pending,
    );
  }
}

class BookingEntity {
  final String id;
  final String teacherId;
  final String studentId;
  final DateTime scheduledAt;
  final BookingStatus status;
  final String? teacherName; // Helper field for UI

  BookingEntity({
    required this.id,
    required this.teacherId,
    required this.studentId,
    required this.scheduledAt,
    required this.status,
    this.teacherName,
  });
}
