import 'package:freshBakes/features/auth/forget_password/domain/repositories/forget_pass_repository.dart';

class ResetPasswordUseCase {
  final ForgetPasswordRepository repository;

  ResetPasswordUseCase({required this.repository});

  Future<void> execute(String email, String otp, String newPassword) async {
    try {
      await repository.resetPassword(email, otp, newPassword);
    } catch (e, stackTrace) {
rethrow;    }
  }
}
