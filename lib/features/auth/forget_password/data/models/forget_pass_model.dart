// forget_pass_model.dart
import 'dart:convert';
import 'package:freshBakes/features/auth/forget_password/domain/entities/forget_pass_entity.dart';

class ForgetPasswordModel extends ForgetPasswordEntity {
  ForgetPasswordModel({
    required String status,
    required String msg,
    required Data data,
  }) : super(status: status, msg: msg, data: data);

  // fromJson constructor to parse the response
  factory ForgetPasswordModel.fromJson(Map<String, dynamic> json) {
    return ForgetPasswordModel(
      status: json['status'],
      msg: json['msg'],
      data: Data.fromJson(json['data']),
    );
  }

  // Convert the model to entity
  @override
  ForgetPasswordEntity toEntity() {
    return ForgetPasswordEntity(
      status: this.status,
      msg: this.msg,
      data: this.data,
    );
  }
}
