import '../../domain/entities/teacher_entity.dart';

class TeacherModel extends TeacherEntity {
  TeacherModel({
    required super.id,
    required super.fullName,
    required super.bio,
    required super.subjects,
    required super.hourlyRate,
    required super.location,
    required super.rating,
  });

  factory TeacherModel.fromJson(Map<String, dynamic> json) {
    return TeacherModel(
      id: json['id'] as String,
      fullName: json['full_name'] as String,
      bio: json['bio'] as String,
      subjects: List<String>.from(json['subjects'] as List),
      hourlyRate: json['hourly_rate'] as int,
      location: json['location'] as String,
      rating: (json['rating'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'full_name': fullName,
      'bio': bio,
      'subjects': subjects,
      'hourly_rate': hourlyRate,
      'location': location,
      'rating': rating,
    };
  }

  TeacherEntity toEntity() {
    return TeacherEntity(
      id: id,
      fullName: fullName,
      bio: bio,
      subjects: subjects,
      hourlyRate: hourlyRate,
      location: location,
      rating: rating,
    );
  }
}
