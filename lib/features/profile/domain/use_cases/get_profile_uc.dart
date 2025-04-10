import 'dart:developer';

import 'package:freshBakes/features/profile/domain/entities/profile_entity.dart'; // Use entities
import 'package:freshBakes/features/profile/domain/repositories/profile_repository.dart';

class GetProfileUseCase {
  final ProfileRepository repository;

  GetProfileUseCase({required this.repository});

  Future<ProfileEntity> execute() async {
    try {
       final profile = await repository.getProfile();
      return profile;
    } catch (e, stackTrace) {
      log('[UseCase Error] Failed to fetch profile: $e\n$stackTrace');
      rethrow;
    }
  }
}
