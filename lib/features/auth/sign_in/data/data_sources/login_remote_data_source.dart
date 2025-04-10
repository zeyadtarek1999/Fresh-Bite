import 'dart:developer';
import 'package:freshBakes/core/api/api_consumer.dart';
import 'package:freshBakes/core/api/end_points.dart';
import 'package:freshBakes/core/app_constants/local_cache_keys.dart';
import 'package:freshBakes/core/helpers/shared_prefrences.dart';
import 'package:freshBakes/features/auth/sign_in/data/models/login_model.dart';
import 'package:freshBakes/features/auth/sign_in/domain/use_cases/login_uc.dart';

import 'package:freshBakes/injection_container.dart';

abstract class LoginRemoteDataSource {
  Future<LoginModel> loginUser(LoginParams params);
}

class LoginRemoteDataSourceImpl implements LoginRemoteDataSource {
  final ApiConsumer client;

  LoginRemoteDataSourceImpl({required this.client});

  @override
  Future<LoginModel> loginUser(LoginParams params) async {
    try {
      final body = params.toJson();
      log('[API Request] Logging in with parameters: $body');

      final response = await client.post(
        '${EndPoints.baseUrl}${EndPoints.login}',
        body: body,
      );

      log('[API Response] Raw response: $response');

      final loginResponse = LoginModel.fromJson(response);

      final token = response['data']['token'];
      final role = response['data']['role'];
      final userId = response['data']['user']['id'];

      final cache = getIt<CacheHelper>();
      await cache.saveData(key: AppLocalCacheKey.token, val: token);
      await cache.saveData(key: AppLocalCacheKey.role, val: role);
      await cache.saveData(key: AppLocalCacheKey.userId, val: userId);

      log('[Cache] Token, role, and userId saved to local storage');

      return loginResponse;
    } catch (error, stackTrace) {
      log('[API Error] Failed to login user: $error\nStackTrace: $stackTrace');
      rethrow;
    }
  }
}
