class TeacherEntity {
  final String id;
  final String fullName;
  final String bio;
  final List<String> subjects;
  final int hourlyRate;
  final String location;
  final double rating;

  TeacherEntity({
    required this.id,
    required this.fullName,
    required this.bio,
    required this.subjects,
    required this.hourlyRate,
    required this.location,
    required this.rating,
  });
}
