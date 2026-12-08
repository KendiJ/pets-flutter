// lib/features/auth/domain/user_model.dart
class AppUser {
  final String id;
  final String name;
  final String email;
  final String token;

  const AppUser({
    required this.id,
    required this.name,
    required this.email,
    required this.token,
  });

  factory AppUser.fromAuthJson(Map<String, dynamic> json) {
    final userMap = json['user'] as Map<String, dynamic>;
    return AppUser(
      id: userMap['id'] as String,
      name: userMap['name'] as String,
      email: userMap['email'] as String,
      token: json['token'] as String,
    );
  }
}