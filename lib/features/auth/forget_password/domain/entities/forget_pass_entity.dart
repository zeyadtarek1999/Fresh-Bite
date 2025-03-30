// forget_pass_entity.dart
class ForgetPasswordEntity {
  final String status;
  final String msg;
  final Data data;

  ForgetPasswordEntity({
    required this.status,
    required this.msg,
    required this.data,
  });

  // Factory constructor to create the entity from a JSON response
  factory ForgetPasswordEntity.fromJson(Map<String, dynamic> json) {
    return ForgetPasswordEntity(
      status: json['status'] as String,
      msg: json['msg'] as String,
      data: Data.fromJson(json['data']),
    );
  }

  // To JSON method for sending data to the backend
  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'msg': msg,
      'data': data.toJson(),
    };
  }
}

class Data {
  final int otp;

  Data({required this.otp});

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      otp: json['otp'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'otp': otp,
    };
  }
}
