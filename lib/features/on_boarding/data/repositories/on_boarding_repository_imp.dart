// lib/features/on_boarding/data/repositories/on_boarding_repository_impl.dart
import 'dart:developer';

import 'package:FreshBite/features/on_boarding/data/data_sources/on_boarding_remote_data_source.dart';
import 'package:FreshBite/features/on_boarding/domain/entities/setting_entity.dart';
import 'package:FreshBite/features/on_boarding/domain/repositories/on_boarding_repository.dart';

class OnboardingRepositoryImpl implements OnboardingRepository {
  final OnboardingRemoteDataSource remoteDataSource;

  OnboardingRepositoryImpl({required this.remoteDataSource});

  @override
  Future<SettingsEntity> getSettingData() async {
    try {
      // remoteDataSource.getSettingData() should return SettingsModel,
      // which extends SettingsEntity after the refactor.
      final settingsModel = await remoteDataSource.getSettingData();

      // Option 1 (recommended): return the model directly since it is an Entity.
      return settingsModel;

      // Option 2: if you kept a toEntity() helper on the model:
      // return settingsModel.toEntity();
    } catch (error, stackTrace) {
      log('[Repository Error] Failed to get settings data: $error\nStackTrace: $stackTrace');
      rethrow;
    }
  }
}
