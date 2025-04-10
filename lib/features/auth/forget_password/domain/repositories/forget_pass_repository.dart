// forget_password_repository.dart

import 'package:freshBakes/features/auth/forget_password/domain/entities/forget_pass_entity.dart';

abstract class ForgetPasswordRepository {
  Future<ForgetPasswordEntity> forgetPassword(String email);
  Future<void> verifyForgetPassword(String email, String otp);
  Future<void> resetPassword(String email, String otp, String newPassword);

}
