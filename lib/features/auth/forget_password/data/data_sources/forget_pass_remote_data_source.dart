import 'dart:developer';
import 'package:freshBakes/core/api/api_consumer.dart';
import 'package:freshBakes/core/api/end_points.dart';
import 'package:freshBakes/features/auth/forget_password/data/models/forget_pass_model.dart';

abstract class ForgetPasswordRemoteDataSource {
  Future<ForgetPasswordModel> forgetPassword(String email);
  Future<void> verifyForgetPassword(String email, String otp);
  Future<void> resetPassword(String email, String otp, String newPassword);

}

class ForgetPasswordRemoteDataSourceImpl implements ForgetPasswordRemoteDataSource {
  final ApiConsumer client;

  ForgetPasswordRemoteDataSourceImpl({required this.client});

  @override
  Future<ForgetPasswordModel> forgetPassword(String email) async {
    try {
      final response = await client.post(
        '${EndPoints.baseUrl}${EndPoints.forgetPass}',
        body: {
          'email': email,
        },
      );

      log('[API Response] ForgetPassword: $response');

       return ForgetPasswordModel.fromJson(response);
    } catch (error, stackTrace) {
      log('[API Error] Failed to forget password: $error\n$stackTrace');
      rethrow;
    }
  }
  @override
  Future<void> verifyForgetPassword(String email, String otp) async {
    try {
      final response = await client.post(
        '${EndPoints.baseUrl}${EndPoints.verifyForgetPass}',
        body: {
          'email': email,
          'otp': otp,
        },
      );

      log('[API Response] VerifyForgetPassword: $response');
    } catch (error, stackTrace) {
      log('[API Error] Failed to verify OTP: $error\n$stackTrace');
      rethrow;
    }
  }

  @override
  Future<void> resetPassword(String email, String otp, String newPassword) async {
    try {
      final response = await client.post(
        '${EndPoints.baseUrl}${EndPoints.resetPassword}',
        body: {
          'email': email,
          'otp': otp,
          'new_password': newPassword,
        },
      );

      log('[API Response] ResetPassword: $response');
    } catch (error, stackTrace) {
      log('[API Error] Failed to reset password: $error\n$stackTrace');
      rethrow;
    }
  }
}
