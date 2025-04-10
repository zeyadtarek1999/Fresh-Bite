 import 'package:freshBakes/app.dart';
import 'package:dio/dio.dart';
import 'package:freshBakes/injection_container.dart';
import 'package:freshBakes/core/app_constants/local_cache_keys.dart';
import 'package:freshBakes/core/helpers/shared_prefrences.dart';
import 'package:freshBakes/core/network/netwok_info.dart';
import 'package:easy_localization/easy_localization.dart';

class AppInterceptors extends Interceptor {
  @override
  Future<void> onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    if (await getIt<NetworkInfo>().isConnected) {
      String? token = getIt<CacheHelper>().getData(key: AppLocalCacheKey.token);
      if (token != null) {
        options.headers['Authorization'] = 'Bearer $token';
      }
      options.headers['Content-Language'] = navigatorKey.currentContext!.locale.languageCode;

      super.onRequest(options, handler);
    } else {
      handler.next(options);
    }
  }
}
