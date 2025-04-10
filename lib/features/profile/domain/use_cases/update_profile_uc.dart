import 'dart:developer';

import 'package:freshBakes/features/profile/domain/repositories/profile_repository.dart';

class UpdateProfileUseCase {
  final ProfileRepository repository;

  UpdateProfileUseCase({required this.repository});

  Future<void> execute(Map<String, dynamic> updatedData) async {
    try {
      log('[UseCase] Updating profile with data: $updatedData');
      await repository.updateProfile(updatedData);
    } catch (e, stackTrace) {
      log('[UseCase Error] Failed to update profile: $e\n$stackTrace');
      rethrow;
    }
  }
}
