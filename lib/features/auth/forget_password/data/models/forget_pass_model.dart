// forget_pass_model.dart
import 'dart:convert';

import '../../domain/entities/forget_pass_entity.dart';

class ForgetPasswordModel extends ForgetPasswordEntity {
  ForgetPasswordModel({
    required String status,
    required String msg,
    Data? data,
  }) : super(status: status, msg: msg, data: data);

  factory ForgetPasswordModel.fromJson(Map<String, dynamic> json) {
    final rawData = json['data'];

    Data? parsedData;
    if (rawData is List) {
      if (rawData.isNotEmpty) {
        parsedData = Data.fromJson(rawData.first);
      } else {
        parsedData = null; // or Data.empty() if you prefer
      }
    } else if (rawData is Map<String, dynamic>) {
      parsedData = Data.fromJson(rawData);
    }

    return ForgetPasswordModel(
      status: json['status'],
      msg: json['msg'],
      data: parsedData,
    );
  }

  @override
  ForgetPasswordEntity toEntity() {
    return ForgetPasswordEntity(
      status: this.status,
      msg: this.msg,
      data: this.data,
    );
  }
}
