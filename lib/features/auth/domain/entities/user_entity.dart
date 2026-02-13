class UserEntity {
  final String id;
  final String email;
  final String? fullName;
  final String role; // 'student' or 'teacher'

  const UserEntity({
    required this.id,
    required this.email,
    this.fullName,
    required this.role,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
  
    return other is UserEntity &&
      other.id == id &&
      other.email == email &&
      other.fullName == fullName &&
      other.role == role;
  }

  @override
  int get hashCode {
    return id.hashCode ^
      email.hashCode ^
      fullName.hashCode ^
      role.hashCode;
  }
}
