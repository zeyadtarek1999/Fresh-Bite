class ForgetPasswordEntity {
  final String status;
  final String msg;
  final Data? data;

  ForgetPasswordEntity({
    required this.status,
    required this.msg,
    this.data,
  });

  factory ForgetPasswordEntity.fromJson(Map<String, dynamic> json) {
    final rawData = json['data'];

    Data? parsedData;
    if (rawData is List && rawData.isNotEmpty) {
      parsedData = Data.fromJson(rawData.first);
    } else if (rawData is Map<String, dynamic>) {
      parsedData = Data.fromJson(rawData);
    } else {
      parsedData = null;
    }

    return ForgetPasswordEntity(
      status: json['status'] as String,
      msg: json['msg'] as String,
      data: parsedData,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'msg': msg,
      'data': data?.toJson(), // ✅ null-safe
    };
  }
}
class Data {
  final int? otp; // ✅ make it nullable just in case

  Data({this.otp});

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      otp: json['otp'] != null ? json['otp'] as int : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'otp': otp,
    };
  }
}
