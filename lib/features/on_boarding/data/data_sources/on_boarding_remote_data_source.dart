import 'dart:developer';

import 'package:freshBakes/core/api/api_consumer.dart';
import 'package:freshBakes/core/api/end_points.dart';
import 'package:freshBakes/features/on_boarding/data/models/setting_model.dart';

abstract class OnboardingRemoteDataSource {
  Future<SettingsModel> getSettingData();
}

class OnboardingRemoteDataSourceImpl implements OnboardingRemoteDataSource {
  final ApiConsumer client;

  OnboardingRemoteDataSourceImpl({required this.client});

  @override
  Future<SettingsModel> getSettingData() async {
    try {
      log('[API Request] Fetching onboarding data');

      final response = await client.get(
        '${EndPoints.baseUrl}${EndPoints.setting}',
      );

      log('[API Response] Raw response: $response');

       final data = response['data'];



       final onboardingResponse = SettingsModel.fromJson(data);

      log('[API Response] Successfully parsed OnboardingModel');

      return onboardingResponse;
    } catch (error, stackTrace) {
      log('[API Error] Failed to fetch onboarding data: $error\nStackTrace: $stackTrace');
      rethrow;
    }
  }
}
