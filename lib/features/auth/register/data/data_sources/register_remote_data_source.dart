import 'dart:developer';

import 'package:bakeHouse/core/api/api_consumer.dart';
import 'package:bakeHouse/core/api/end_points.dart';
import 'package:bakeHouse/core/app_constants/local_cache_keys.dart';
import 'package:bakeHouse/core/helpers/shared_prefrences.dart';
import 'package:bakeHouse/features/auth/register/data/models/user_model.dart';
import 'package:bakeHouse/features/auth/register/domain/use_cases/register_uc.dart';
import 'package:bakeHouse/injection_container.dart';

abstract class RegisterRemoteDataSource {
  Future<RegisterResponseModel> registerUser(RegisterParams params);
}

class RegisterRemoteDataSourceImpl implements RegisterRemoteDataSource {
  final ApiConsumer client;

  RegisterRemoteDataSourceImpl({required this.client});

  @override
  Future<RegisterResponseModel> registerUser(RegisterParams params) async {
    try {
      final body = params.toJson();

      log('[API Request] Registering user with parameters: $body');

      final response = await client.post(
        '${EndPoints.baseUrl}${EndPoints.register}',
        body: body,
      );

      log('[API Response] Raw response: $response');

      final registerResponse = RegisterResponseModel.fromJson(response);

      log('[API Response] Successfully parsed RegisterResponseModel');

      ///  Save token, role, and user id in cache
      final token = response['data']['token'];
      final role = response['data']['role'];
      final userId = response['data']['user']['id'];

      final cache = getIt<CacheHelper>();
      await cache.saveData(key: AppLocalCacheKey.token, val: token);
      await cache.saveData(key: AppLocalCacheKey.role, val: role);
      await cache.saveData(key: AppLocalCacheKey.userId, val: userId);

      log('[Cache] Token, role, and userId saved to local storage');

      return registerResponse;
    } catch (error, stackTrace) {
      log('[API Error] Failed to register user: $error\nStackTrace: $stackTrace');
      rethrow;
    }
  }
}
