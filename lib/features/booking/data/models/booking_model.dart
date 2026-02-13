import '../../domain/entities/booking_entity.dart';

class BookingModel extends BookingEntity {
  BookingModel({
    required super.id,
    required super.teacherId,
    required super.studentId,
    required super.scheduledAt,
    required super.status,
    super.teacherName,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      id: json['id'] as String,
      teacherId: json['teacher_id'] as String,
      studentId: json['student_id'] as String,
      scheduledAt: DateTime.parse(json['scheduled_at'] as String),
      status: BookingStatus.fromString(json['status'] as String),
      // If we join with teachers table, we might get the teacher name
      teacherName: json['teachers_profiles']?['full_name'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'teacher_id': teacherId,
      'student_id': studentId,
      'scheduled_at': scheduledAt.toIso8601String(),
      'status': status.name,
    };
  }

  BookingEntity toEntity() {
    return BookingEntity(
      id: id,
      teacherId: teacherId,
      studentId: studentId,
      scheduledAt: scheduledAt,
      status: status,
      teacherName: teacherName,
    );
  }
}
