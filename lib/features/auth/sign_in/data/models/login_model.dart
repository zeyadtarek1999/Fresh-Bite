import '../../domain/entities/login_entity.dart';

class LoginModel extends LoginEntity {
  const LoginModel({
    required int id,
    required String name,
    required String email,
    required String phone,
    required String role,
    required String token,
  }) : super(
    id: id,
    name: name,
    email: email,
    phone: phone,
    role: role,
    token: token,
  );

  factory LoginModel.fromJson(Map<String, dynamic> json) {
    final user = json['data']['user'];
    return LoginModel(
      id: user['id'],
      name: user['name'],
      email: user['email'],
      phone: user['phone'],
      role: json['data']['role'],
      token: json['data']['token'],
    );
  }
}
