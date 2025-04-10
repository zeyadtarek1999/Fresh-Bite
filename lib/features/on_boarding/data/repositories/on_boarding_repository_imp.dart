import 'dart:developer';

import 'package:freshBakes/features/on_boarding/data/data_sources/on_boarding_remote_data_source.dart';
import 'package:freshBakes/features/on_boarding/domain/entities/setting_entity.dart';
import 'package:freshBakes/features/on_boarding/domain/repositories/on_boarding_repository.dart';

class OnboardingRepositoryImpl implements OnboardingRepository {
  final OnboardingRemoteDataSource remoteDataSource;

  OnboardingRepositoryImpl({required this.remoteDataSource});

  @override
  Future<SettingsEntity> getSettingData() async {
    try {
       final settingsModel = await remoteDataSource.getSettingData();

      return SettingsEntity(
        bannerImage: settingsModel.bannerImage,
        productListTextEn: settingsModel.productListTextEn,
        productListTextAr: settingsModel.productListTextAr,
        dayStart: settingsModel.dayStart,
        dayEnd: settingsModel.dayEnd,
        minimumOrder: settingsModel.minimumOrder,
      );
    } catch (error, stackTrace) {
      log(
          '[Repository Error] Failed to get settings data: $error\nStackTrace: $stackTrace');
      rethrow;
    }
  }

}