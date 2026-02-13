import '../../domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.id,
    required super.email,
    super.fullName,
    required super.role,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      email: json['email'] as String,
      fullName: json['user_metadata']?['full_name'] as String?,
      role: json['user_metadata']?['role'] as String? ?? 'student',
    );
  }

  factory UserModel.fromSupabaseUser(dynamic user) {
     // Handling Supabase User object which might be accessed differently depending on package version
     // But typically we extract from user metadata or public table.
     // For this architecture, we assume user_metadata holds role and name.
     final metadata = user.userMetadata as Map<String, dynamic>?;
     return UserModel(
       id: user.id,
       email: user.email ?? '',
       fullName: metadata?['full_name'],
       role: metadata?['role'] ?? 'student',
     );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'full_name': fullName,
      'role': role,
    };
  }
}
