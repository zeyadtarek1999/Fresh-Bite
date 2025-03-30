class LoginEntity {
  final int id;
  final String name;
  final String email;
  final String phone;
  final String role;
  final String token;

  const LoginEntity({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.role,
    required this.token,
  });
}
