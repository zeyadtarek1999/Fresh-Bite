import 'dart:developer';
import 'package:FreshBite/features/on_boarding/domain/entities/setting_entity.dart';
import 'package:FreshBite/features/on_boarding/domain/repositories/on_boarding_repository.dart';

class GetSettingsUseCase {
  final OnboardingRepository repository;

  // Constructor that ensures the repository is passed
  GetSettingsUseCase({required this.repository});

   Future<SettingsEntity> call() async {
    try {
       final settingsEntity = await repository.getSettingData();
      return settingsEntity;
    } catch (error, stackTrace) {
       log('[Use Case Error] Failed to get settings data: $error\nStackTrace: $stackTrace');
      rethrow;
    }
  }
}
