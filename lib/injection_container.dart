import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:FreshBite/core/helpers/cart_sql.dart';
import 'package:FreshBite/core/services/permission_service.dart';
import 'package:FreshBite/core/services/phone_service.dart';
import 'package:FreshBite/features/addresses/data/data_sources/address_remote_data_source.dart';
import 'package:FreshBite/features/addresses/data/repositories/address_repository_imp.dart';
import 'package:FreshBite/features/addresses/domain/repositories/address_repository.dart';
import 'package:FreshBite/features/addresses/domain/use_cases/add_address_uc.dart';
import 'package:FreshBite/features/addresses/domain/use_cases/delete_address_uc.dart';
import 'package:FreshBite/features/addresses/domain/use_cases/get_area_uc.dart';
import 'package:FreshBite/features/addresses/domain/use_cases/get_cities_uc.dart';
import 'package:FreshBite/features/addresses/domain/use_cases/get_streat_uc.dart';
import 'package:FreshBite/features/addresses/domain/use_cases/get_user_address_uc.dart';
import 'package:FreshBite/features/addresses/domain/use_cases/update_address_uc.dart';
import 'package:FreshBite/features/addresses/presentation/manager/addresses_cubit.dart';
import 'package:FreshBite/features/auth/forget_password/data/data_sources/forget_pass_remote_data_source.dart';
import 'package:FreshBite/features/auth/forget_password/data/repositories/forget_pass_repository_imp.dart';
import 'package:FreshBite/features/auth/forget_password/domain/repositories/forget_pass_repository.dart';
import 'package:FreshBite/features/auth/forget_password/domain/use_cases/forget_pass_uc.dart';
import 'package:FreshBite/features/auth/forget_password/domain/use_cases/reset_pass_uc.dart';
import 'package:FreshBite/features/auth/forget_password/domain/use_cases/verify_forget_pass_uc.dart';
import 'package:FreshBite/features/auth/forget_password/presentation/manager/forger_pass_cubit/forget_pass_cubit.dart';
import 'package:FreshBite/features/auth/forget_password/presentation/manager/otp_cubit/otp_cubit.dart';
import 'package:FreshBite/features/auth/register/data/data_sources/register_remote_data_source.dart';
import 'package:FreshBite/features/auth/register/data/repositories/register_repository_imp.dart';
import 'package:FreshBite/features/auth/register/domain/repositories/register_repository.dart';
import 'package:FreshBite/features/auth/register/domain/use_cases/register_uc.dart';
import 'package:FreshBite/features/auth/register/presentation/manager/register_cubit.dart';
import 'package:FreshBite/features/auth/sign_in/data/data_sources/login_remote_data_source.dart';
import 'package:FreshBite/features/auth/sign_in/domain/repositories/login_repository.dart';
import 'package:FreshBite/features/auth/sign_in/domain/use_cases/login_uc.dart';
import 'package:FreshBite/features/auth/sign_in/presentation/manager/sign_in_cubit.dart';
import 'package:FreshBite/features/cart/data/data_sources/cart_remote_data_source.dart';
import 'package:FreshBite/features/cart/data/repositories/cart_repository_imp.dart';
import 'package:FreshBite/features/cart/domain/repositories/cart_repository.dart';
import 'package:FreshBite/features/cart/domain/use_cases/make_order_uc.dart';
import 'package:FreshBite/features/cart/presentation/manager/cart_cubit.dart';
import 'package:FreshBite/features/first_feature/data/data_sources/first_feature_remote_data_source.dart';
import 'package:FreshBite/features/first_feature/data/repositories/first_feature_repo_impl.dart';
import 'package:FreshBite/features/first_feature/domain/repositories/first_feature_repo.dart';
import 'package:FreshBite/features/first_feature/domain/use_cases/first_feature_uc.dart';
import 'package:FreshBite/features/first_feature/presentation/manager/cat_fact_cubit.dart';
import 'package:FreshBite/features/home/data/data_sources/products_remote_data_source.dart';
import 'package:FreshBite/features/home/data/repositories/product_repository_imp.dart';
import 'package:FreshBite/features/home/domain/repositories/product_repository.dart';
import 'package:FreshBite/features/home/domain/use_cases/get_products_uc.dart';
import 'package:FreshBite/features/home/presentation/manager/home_cubit.dart';
import 'package:FreshBite/features/home_layout/presentation/manager/home_layout_cubit.dart';
import 'package:FreshBite/features/my_orders/data/data_sources/order_remote_data_source.dart';
import 'package:FreshBite/features/my_orders/data/repositories/order_repository_imp.dart';
import 'package:FreshBite/features/my_orders/domain/repositories/orders_repository.dart';
import 'package:FreshBite/features/my_orders/domain/use_cases/fetch_my_order_uc.dart';
import 'package:FreshBite/features/my_orders/presentation/manager/my_orders_cubit.dart';
import 'package:FreshBite/features/on_boarding/data/data_sources/on_boarding_remote_data_source.dart';
import 'package:FreshBite/features/on_boarding/data/repositories/on_boarding_repository_imp.dart';
import 'package:FreshBite/features/on_boarding/domain/repositories/on_boarding_repository.dart';
import 'package:FreshBite/features/on_boarding/domain/use_cases/get_setting_data_uc.dart';
import 'package:FreshBite/features/order_details/presentation/manager/order_details_cubit.dart';
import 'package:FreshBite/features/profile/data/data_sources/profile_remote_data_source.dart';
import 'package:FreshBite/features/profile/data/repositories/profile_repository_imp.dart';
import 'package:FreshBite/features/profile/domain/repositories/profile_repository.dart';
import 'package:FreshBite/features/profile/domain/use_cases/change_pass_uc.dart';
import 'package:FreshBite/features/profile/domain/use_cases/get_profile_uc.dart';
import 'package:FreshBite/features/profile/domain/use_cases/get_terms_and_condition_uc.dart';
import 'package:FreshBite/features/profile/domain/use_cases/log_out_uc.dart';
import 'package:FreshBite/features/profile/domain/use_cases/update_profile_uc.dart';
import 'package:FreshBite/features/profile/presentation/manager/profile_cubit.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/api/api_consumer.dart';
import 'core/api/app_interceptors.dart';
import 'core/api/dio_consumer.dart';
import 'core/helpers/shared_prefrences.dart';
import 'core/network/netwok_info.dart';
import 'core/services/alert_service.dart';
import 'core/services/url_launcher_service.dart';
import 'features/auth/sign_in/data/repositories/login_repository_imp.dart';
import 'features/home/domain/use_cases/get_categories_uc.dart';
import 'features/on_boarding/presentation/manager/on_boarding_cubit.dart';

final getIt = GetIt.instance;

Future<void> getItInit() async {
  //! Features

  /// Blocs
  getIt.registerFactory<CatFactCubit>(() => CatFactCubit(featureUc: getIt()));
  getIt.registerFactory<OnBoardingCubit>(() => OnBoardingCubit(   ));
  getIt.registerFactory<RegisterCubit>(() => RegisterCubit(registerUseCase: getIt()));
  getIt.registerFactory<SignInCubit>(() => SignInCubit(  getIt()));
  getIt.registerFactory<ForgetPassCubit>(() => ForgetPassCubit(forgetPasswordUseCase: getIt(), resetPasswordUseCase: getIt()));
  getIt.registerFactory<OtpCubit>(() => OtpCubit(forgetPasswordUseCase: getIt(), verifyForgetPasswordUseCase: getIt()));
  getIt.registerFactory<HomeLayoutCubit>(() => HomeLayoutCubit( ));
  getIt.registerLazySingleton<HomeCubit>(() => HomeCubit(getUserAddressesUseCase: getIt(),getProductsUseCase: getIt(),getSettingsUseCase: getIt() ,getCategoriesUseCase: getIt()));
  getIt.registerLazySingleton<CartCubit>(() => CartCubit( makeOrderUseCase: getIt(), cartDb: getIt()));
  getIt.registerFactory<OrderDetailsCubit>(() => OrderDetailsCubit( ));
  getIt.registerFactory<MyOrdersCubit>(() => MyOrdersCubit( fetchOrdersUseCase: getIt()));
  getIt.registerLazySingleton<ProfileCubit>(() => ProfileCubit( getTermsAndConditionsUseCase: getIt(),changePasswordUseCase: getIt(),logOutUseCase: getIt(),getProfileUseCase: getIt(),updateProfileUseCase: getIt()));
  getIt.registerLazySingleton<AddressesCubit>(() => AddressesCubit(deleteAddressUseCase: getIt(),
    getUserAddressesUseCase: getIt(),updateAddressUseCase: getIt(),
    getCitiesUseCase: getIt(),
    getAreasUseCase: getIt(),
    getStreetsUseCase: getIt(),
    addAddressUseCase: getIt(),
  ));

  /// Use cases
  getIt
      .registerLazySingleton<FirstFeatureUc>(() => FirstFeatureUc(firstFeatureRepository: getIt()));

  getIt
      .registerLazySingleton<RegisterUseCase>(() => RegisterUseCase( getIt()));

  getIt
      .registerLazySingleton<LoginUseCase>(() => LoginUseCase( getIt()));

  getIt
      .registerLazySingleton<GetProductsUseCase>(() => GetProductsUseCase( getIt()));

  getIt
      .registerLazySingleton<MakeOrderUseCase>(() => MakeOrderUseCase( getIt()));

  getIt
      .registerLazySingleton<GetUserAddressesUseCase>(() => GetUserAddressesUseCase( getIt()));

  getIt
      .registerLazySingleton<GetSettingsUseCase>(() => GetSettingsUseCase(  repository: getIt(),));

  getIt
      .registerLazySingleton<LogOutUseCase>(() => LogOutUseCase(  profileRepository: getIt(),));

  getIt
      .registerLazySingleton<FetchOrdersUseCase>(() => FetchOrdersUseCase(  repository: getIt(),));

   getIt.registerLazySingleton<GetCitiesUseCase>(() => GetCitiesUseCase(repository: getIt()));
  getIt.registerLazySingleton<GetAreasUseCase>(() => GetAreasUseCase(repository: getIt()));
  getIt.registerLazySingleton<GetStreetsUseCase>(() => GetStreetsUseCase(repository: getIt()));
  getIt.registerLazySingleton<AddAddressUseCase>(() => AddAddressUseCase(repository: getIt()));
  getIt.registerLazySingleton<UpdateAddressUseCase>(() => UpdateAddressUseCase(addressRepository: getIt()));
  getIt.registerLazySingleton<DeleteAddressUseCase>(() => DeleteAddressUseCase(addressRepository: getIt()));
  getIt.registerLazySingleton<ForgetPasswordUseCase>(() => ForgetPasswordUseCase(repository: getIt()));
  getIt.registerLazySingleton<VerifyForgetPasswordUseCase>(() => VerifyForgetPasswordUseCase(repository: getIt()));
  getIt.registerLazySingleton<ResetPasswordUseCase>(() => ResetPasswordUseCase(repository: getIt()));
  getIt.registerLazySingleton<GetProfileUseCase>(() => GetProfileUseCase(repository: getIt()));
  getIt.registerLazySingleton<UpdateProfileUseCase>(() => UpdateProfileUseCase(repository: getIt()));
  getIt.registerLazySingleton<ChangePasswordUseCase>(() => ChangePasswordUseCase(repository: getIt()));
  getIt.registerLazySingleton<GetTermsAndConditionsUseCase>(() => GetTermsAndConditionsUseCase(repository: getIt()));
  getIt.registerLazySingleton<GetCategoriesUseCase>(() => GetCategoriesUseCase( getIt()));

  /// Repository
  getIt.registerLazySingleton<FirstFeatureRepository>(() =>
      FirstFeatureRepositoryImpl(networkInfo: getIt(), firstFeatureRemoteDataSource: getIt()));

  getIt.registerLazySingleton<RegisterRepository>(() =>
      RegisterRepositoryImpl(remoteDataSource: getIt()));

  getIt.registerLazySingleton<LoginRepository>(() =>
      LoginRepositoryImpl(remoteDataSource: getIt()));

  getIt.registerLazySingleton<ProductsRepository>(() =>
      ProductsRepositoryImpl(remoteDataSource: getIt()));

  getIt.registerLazySingleton<CartRepository>(() =>
      CartRepositoryImpl (remoteDataSource: getIt()));

  getIt.registerLazySingleton<AddressRepository>(() =>
      AddressRepositoryImpl (remoteDataSource: getIt()));

  getIt.registerLazySingleton<OnboardingRepository>(() =>
      OnboardingRepositoryImpl (remoteDataSource: getIt()));

  getIt.registerLazySingleton<ProfileRepository>(() =>
      ProfileRepositoryImpl (profileRemoteDataSource:    getIt()));

  getIt.registerLazySingleton<MyOrdersRepository>(() =>
      MyOrdersRepositoryImpl (remoteDataSource:    getIt()));

  getIt.registerLazySingleton<ForgetPasswordRepository>(() =>
      ForgetPasswordRepositoryImpl (remoteDataSource:    getIt()));

  /// Data Sources
  getIt.registerLazySingleton<FirstFeatureRemoteDataSource>(
      () => FirstFeatureRemoteDataSourceImpl(client: getIt()));

  getIt.registerLazySingleton<RegisterRemoteDataSource>(
      () => RegisterRemoteDataSourceImpl(client: getIt()));

  getIt.registerLazySingleton<LoginRemoteDataSource>(
      () => LoginRemoteDataSourceImpl(client: getIt()));

  getIt.registerLazySingleton<ProductsRemoteDataSource>(
      () => ProductsRemoteDataSourceImpl(client: getIt()));

  getIt.registerLazySingleton<CartRemoteDataSource>(
      () => CartRemoteDataSourceImpl(client: getIt()));

  getIt.registerLazySingleton<AddressRemoteDataSource>(
      () => AddressRemoteDataSourceImpl(client: getIt()));

  getIt.registerLazySingleton<OnboardingRemoteDataSource>(
      () => OnboardingRemoteDataSourceImpl(client: getIt()));

  getIt.registerLazySingleton<ProfileRemoteDataSource>(
      () => ProfileRemoteDataSourceImpl(client: getIt()));

  getIt.registerLazySingleton<MyOrderRemoteDataSource>(
      () => MyOrderRemoteDataSourceImpl(client: getIt()));

  getIt.registerLazySingleton<ForgetPasswordRemoteDataSource>(
      () => ForgetPasswordRemoteDataSourceImpl(client: getIt()));

  /// Core
  getIt.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(connectionChecker: getIt()));
  getIt.registerLazySingleton<ApiConsumer>(() => DioConsumer(client: getIt()));

  /// External
  final SharedPreferences preferences = await SharedPreferences.getInstance();
  getIt.registerLazySingleton(() => preferences);
  getIt.registerLazySingleton(() => AppInterceptors());
  // getIt.registerLazySingleton(() => LogInterceptor(
  //     request: true,
  //     requestBody: true,
  //     requestHeader: true,
  //     responseBody: true,
  //     responseHeader: false,
  //     error: true));
  getIt.registerLazySingleton(() => InternetConnectionChecker());
  getIt.registerLazySingleton(() => CacheHelper());
  getIt.registerLazySingleton(() => UrlLauncherService());
  getIt.registerLazySingleton(() => PermissionService());
  getIt.registerLazySingleton(() => AlertService());
  getIt.registerLazySingleton(() => PhoneService());
  getIt.registerLazySingleton(() => CartDatabaseService());

  getIt.registerLazySingleton(() => PrettyDioLogger(
        request: true,
        requestHeader: true,
        requestBody: true,
        responseHeader: false,
        responseBody: true,
        error: true,
        compact: true,
        maxWidth: 90,
        enabled: kDebugMode,
      ));
  getIt.registerLazySingleton(() => Dio());
}
