class UserEntity {
  final int? id;
  final String? name;
  final String? email;
  final String? phone;

  UserEntity({
    this.id,
    this.name,
    this.email,
    this.phone,
  });
}

class RegisterResponseEntity {
  final String? status;
  final String? msg;
  final UserEntity? user;
  final String? role;
  final String? token;

  RegisterResponseEntity({
    this.status,
    this.msg,
    this.user,
    this.role,
    this.token,
  });
}
