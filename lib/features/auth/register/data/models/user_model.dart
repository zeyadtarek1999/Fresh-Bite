import 'package:freshBakes/features/auth/register/domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  UserModel({
    int? id,
    String? name,
    String? email,
    String? phone,
  }) : super(
    id: id,
    name: name,
    email: email,
    phone: phone,
  );

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as int?,
      name: json['name'] as String?,
      email: json['email'] as String?,
      phone: json['phone'] as String?,
    );
  }
}

class RegisterResponseModel extends RegisterResponseEntity {
  RegisterResponseModel({
    String? status,
    String? msg,
    UserModel? user,
    String? role,
    String? token,
  }) : super(
    status: status,
    msg: msg,
    user: user,
    role: role,
    token: token,
  );

  factory RegisterResponseModel.fromJson(Map<String, dynamic> json) {
    return RegisterResponseModel(
      status: json['status'] as String?,
      msg: json['msg'] as String?,
      user: json['data'] != null
          ? UserModel.fromJson(json['data']['user'] as Map<String, dynamic>)
          : null,
      role: json['data']['role'] as String?,
      token: json['data']['token'] as String?,
    );
  }
}
