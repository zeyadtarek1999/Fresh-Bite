// forget_password_use_case.dart

import 'dart:developer';
import 'package:freshBakes/features/auth/forget_password/domain/repositories/forget_pass_repository.dart';

class VerifyForgetPasswordUseCase {
  final ForgetPasswordRepository repository;

  VerifyForgetPasswordUseCase({required this.repository});

  Future<void> verifyForgetPassword(String email, String otp) async {
    try {
      // Call the repository method to verify the OTP
      await repository.verifyForgetPassword(email, otp);
    } catch (e, stackTrace) {
      log('[UseCase Error] verifyForgetPassword failed: $e\n$stackTrace');
      rethrow;
    }
  }
}
