import 'dart:developer';
import 'package:freshBakes/features/profile/domain/repositories/profile_repository.dart';

class ChangePasswordUseCase {
  final ProfileRepository repository;

  ChangePasswordUseCase({required this.repository});

  Future<void> execute(Map<String, dynamic> passwordData) async {
    try {
      log('[UseCase] Changing password with data: $passwordData');
      await repository.changePassword(passwordData);
    } catch (e, stackTrace) {
      log('[UseCase Error] Failed to change password: $e\n$stackTrace');
      rethrow;
    }
  }
}
