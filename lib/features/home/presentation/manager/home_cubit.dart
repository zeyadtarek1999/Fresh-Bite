import 'dart:developer';

import 'package:bakeHouse/core/enum/alert_enum.dart';
import 'package:bakeHouse/core/services/alert_service.dart';
import 'package:bakeHouse/features/on_boarding/presentation/pages/on_boarding_screen.dart';
import 'package:bakeHouse/generated/locale_keys.g.dart';
import 'package:bloc/bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakeHouse/app.dart';
import 'package:bakeHouse/core/helpers/cart_sql.dart';
import 'package:bakeHouse/core/helpers/shared_prefrences.dart';
import 'package:bakeHouse/core/utils/app_colors.dart';
import 'package:bakeHouse/features/addresses/domain/use_cases/get_user_address_uc.dart';
import 'package:bakeHouse/features/addresses/presentation/widgets/add_new_address_bottom_sheet.dart';
import 'package:bakeHouse/features/home/domain/entities/products_entity.dart';
import 'package:bakeHouse/features/home/domain/use_cases/get_products_uc.dart';
import 'package:bakeHouse/features/home/presentation/widgets/time_restriction_dialog_widget.dart';
import 'package:bakeHouse/features/on_boarding/domain/entities/setting_entity.dart';
import 'package:bakeHouse/injection_container.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:meta/meta.dart';

import '../../../../core/app_constants/local_cache_keys.dart';
import '../../../addresses/domain/entities/user_address_entity.dart';
import '../../../on_boarding/domain/use_cases/get_setting_data_uc.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final GetProductsUseCase getProductsUseCase;
  final GetUserAddressesUseCase getUserAddressesUseCase;
  final GetSettingsUseCase getSettingsUseCase;

  HomeCubit({
    required this.getProductsUseCase,
    required this.getUserAddressesUseCase,
    required this.getSettingsUseCase,
  }) : super(HomeInitial());

  final CartDatabaseService cartDatabase = getIt<CartDatabaseService>();

  List<CategoryWithProductsEntity> allProducts = [];
  List<UserAddressEntity> userAddresses = [];

  Map<String, bool> addedToCart = {};
  bool isOrderAllowed = true;

  Future<void> fetchProducts() async {
    emit(HomeLoading());

    try {
      final products = await getProductsUseCase.call();
      allProducts = products;

      await _checkCartForProducts(products);

      emit(HomeLoaded(products));
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }
int badgeCount =0;
  Future<void> _checkCartForProducts(
      List<CategoryWithProductsEntity> products) async {
    final cartProducts = await cartDatabase.getAllCartProducts();

    for (var category in products) {
      for (var product in category.products) {
        final isInCart = cartProducts.any((cartProduct) =>
        cartProduct.id == product.id);
        addedToCart[product.id.toString()] = isInCart;
      }
    }
  }

  Future<void> updateCartBadgeCount() async {
    final cartProducts = await cartDatabase.getAllCartProducts();
    badgeCount = cartProducts.length;
    emit(HomeProductUpdated()); // Emit updated state to rebuild UI
  }

  // This function is called when a product is toggled in the cart
  Future<void> toggleAddToCart(ProductEntity product, BuildContext context) async {
    final productId = product.id.toString();

    if (!isOrderAllowed) {
      showTimeRestrictionDialog(context);
      return;
    }

    final isInCart = addedToCart[productId] ?? false;
    addedToCart[productId] = !isInCart;

    if (!isInCart) {
      await cartDatabase.insertProduct(product);
    } else {
      await cartDatabase.deleteProduct(product.id);
    }

    await updateCartBadgeCount(); // Update the badge count after adding/removing product

    emit(HomeProductUpdated());
  }



  Future<void> checkOrderTime() async {
    isOrderAllowed = await canPlaceOrder();
    emit(HomeLoaded([]));
  }

  String? dayStart;
  String? dayEnd;
  late DateTime startTime;
  late DateTime endTime;

  Future<bool> canPlaceOrder() async {
    try {
      // Fetch dayStart and dayEnd from cache
      dayStart =
      await getIt<CacheHelper>().getData(key: AppLocalCacheKey.dayStart);
      dayEnd = await getIt<CacheHelper>().getData(key: AppLocalCacheKey.dayEnd);

      if (dayStart == null || dayEnd == null) {
        log(
            "⚠️ dayStart or dayEnd is null: dayStart=$dayStart, dayEnd=$dayEnd");
        return false;
      }

      final now = DateTime.now();
      startTime = _combineDateAndTime(now, dayStart!);
      final endTimeRaw = _combineDateAndTime(now, dayEnd!);

      endTime = endTimeRaw.isBefore(startTime)
          ? endTimeRaw.add(Duration(days: 1))
          : endTimeRaw;

      log("🕐 now: $now");
      log("📍 startTime: $startTime");
      log("📍 endTime: $endTime");

      final allowed = now.isAfter(startTime) && now.isBefore(endTime);
      log("✅ isOrderAllowed: $allowed");
      return allowed;
    } catch (e) {
      log("❌ Error checking order time: $e");
      return false;
    }
  }

  // Helper function to combine date and time
  DateTime _combineDateAndTime(DateTime date, String timeString) {
    final timeParts = timeString.split(':');
    final hours = int.parse(timeParts[0]);
    final minutes = int.parse(timeParts[1]);
    return DateTime(date.year, date.month, date.day, hours, minutes);
  }


  void showTimeRestrictionDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return const TimeRestrictionDialog();
      },
    );
  }


  Future<void> fetchUserAddresses(BuildContext context) async {
    try {
      final addresses = await getUserAddressesUseCase.execute();
      userAddresses = addresses;

      if (userAddresses.isEmpty) {
        showNoAddressesBottomSheet(context);
      }
      emit(HomeLoaded([]));
    } catch (e) {
      emit(HomeError('Failed to fetch addresses: $e'));
    }
  }

  void showNoAddressesBottomSheet(BuildContext context) {
    showModalBottomSheet(
      backgroundColor: AppColors.white,
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(16.r),
        ),
      ),
      builder: (BuildContext context) {
        return AddNewAddressBottomSheet(userAddresses: userAddresses,);
      },
    );
  }

  SettingsEntity? settingsEntity;

  Future<void> fetchSettings() async {
    try {
      // Emit loading state while fetching the settings
      emit(HomeLoading());

      // Fetch settings entity using the use case
      settingsEntity = await getSettingsUseCase();

      if (settingsEntity != null) {
        // Log successful settings fetch
        log('[OnBoarding] Settings fetched: Banner Image - ${settingsEntity!
            .bannerImage}');
        log(
            '[OnBoarding] Settings fetched: Product List Text (EN) - ${settingsEntity!
                .productListTextEn}');

        // Save the settings in local cache
        await _saveSettingsToCache(settingsEntity!);

        // Emit HomeLoaded state with an empty list (as per your original code)
        emit(HomeLoaded([]));

        // Check if orders can be placed based on the fetched settings
        // await checkOrderTime();
      } else {
        // Log and emit error state if settings are null
        log('[OnBoarding] Settings data is null');
        emit(HomeError('Settings data is null'));
      }
    } catch (error, stackTrace) {
      // Log error and stack trace in case of failure
      log(
          '[OnBoarding] Failed to fetch settings data: $error\nStackTrace: $stackTrace');
      emit(HomeError(error.toString()));
    }
  }

// Method to save settings in cache
  Future<void> _saveSettingsToCache(SettingsEntity settings) async {
    try {
      await getIt<CacheHelper>().saveData(
          key: AppLocalCacheKey.dayStart, val: settings.dayStart);
      await getIt<CacheHelper>().saveData(
          key: AppLocalCacheKey.dayEnd, val: settings.dayEnd);
      await getIt<CacheHelper>().saveData(
          key: AppLocalCacheKey.minimumOrder, val: settings.minimumOrder);
      log('[OnBoarding] Settings saved to cache successfully');
    } catch (error) {
      log('[OnBoarding] Error saving settings to cache: $error');
    }
  }
  Future<void> checkRoleAndNavigate(BuildContext context) async {
    // Fetch the role from cache
    String? role = await getIt<CacheHelper>().getData(key: AppLocalCacheKey.role);

    // Print the fetched role for debugging
    print("Fetched role: $role");

    if (role != 'client') {
      // Print a message when the role is not 'client'
      print("Role is not 'client', showing alert and navigating to onboarding.");

      // Clear specific stored data (role, token, id)
      await getIt<CacheHelper>().removeData(key: AppLocalCacheKey.role); // Remove role
      print("Cleared role");

      await getIt<CacheHelper>().removeData(key: AppLocalCacheKey.token); // Remove token
      print("Cleared token");

      await getIt<CacheHelper>().removeData(key: AppLocalCacheKey.userId); // Remove user ID
      print("Cleared user ID");

      // Check if the widget is still mounted before performing context-dependent operations
      if (context.mounted) {
        // Show the error alert
        getIt<AlertService>().showAlert(
          context: context,  // Pass the valid context here
          title: LocaleKeys.error.tr(),
          subtitle: 'This app is for clients only.', // Customize the error message
          status: AlertStatus.error,
        );

        // Navigate to the onboarding screen
        Navigator.pushAndRemoveUntil(
          context, // Use the valid context directly
          MaterialPageRoute(builder: (context) => OnBoardingScreen()), // Replace with your onboarding screen
              (route) => false, // Remove all previous routes
        );
      } else {
        print("Context is no longer valid.");
      }
    } else {
      // Print a message when the role is 'client'
      print("Role is 'client', no action needed.");
    }
  }

}