// forget_password_repository_impl.dart

import 'dart:developer';
import 'package:freshBakes/features/auth/forget_password/data/data_sources/forget_pass_remote_data_source.dart';
import 'package:freshBakes/features/auth/forget_password/domain/entities/forget_pass_entity.dart';
import 'package:freshBakes/features/auth/forget_password/domain/repositories/forget_pass_repository.dart';

class ForgetPasswordRepositoryImpl implements ForgetPasswordRepository {
  final ForgetPasswordRemoteDataSource remoteDataSource;

  ForgetPasswordRepositoryImpl({required this.remoteDataSource});

  @override
  Future<ForgetPasswordEntity> forgetPassword(String email) async {
    try {
       final model = await remoteDataSource.forgetPassword(email);

       return model.toEntity();
    } catch (e, stackTrace) {
      log('[Repository Error] forgetPassword failed: $e\n$stackTrace');
      rethrow;
    }
  }

  @override
  Future<void> verifyForgetPassword(String email, String otp) async {
    try {
       await remoteDataSource.verifyForgetPassword(email, otp);

     } catch (e, stackTrace) {
      log('[Repository Error] verifyForgetPassword failed: $e\n$stackTrace');
      rethrow;
    }
  }
  @override
  Future<void> resetPassword(String email, String otp, String newPassword) async {   
    try {
      await remoteDataSource.resetPassword(email, otp, newPassword);
    } catch (e, stackTrace) {
      log('[Repository Error] resetPassword failed: $e\n$stackTrace');
      rethrow;
    }
  }
}
