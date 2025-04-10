// forget_password_use_case.dart

import 'dart:developer';
import 'package:freshBakes/features/auth/forget_password/domain/repositories/forget_pass_repository.dart';
import 'package:freshBakes/features/auth/forget_password/domain/entities/forget_pass_entity.dart';

class ForgetPasswordUseCase {
  final ForgetPasswordRepository repository;

  ForgetPasswordUseCase({required this.repository});

  Future<ForgetPasswordEntity> forgetPassword(String email) async {
    try {
       final result = await repository.forgetPassword(email);

       return result;
    } catch (e, stackTrace) {
      log('[UseCase Error] forgetPassword failed: $e\n$stackTrace');
      rethrow;
    }
  }
}
