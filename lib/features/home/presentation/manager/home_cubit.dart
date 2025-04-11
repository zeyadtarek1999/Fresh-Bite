import 'dart:developer';

import 'package:freshBakes/core/enum/alert_enum.dart';
import 'package:freshBakes/core/services/alert_service.dart';
import 'package:freshBakes/features/on_boarding/presentation/pages/on_boarding_screen.dart';
import 'package:freshBakes/generated/locale_keys.g.dart';
import 'package:bloc/bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:freshBakes/app.dart';
import 'package:freshBakes/core/helpers/cart_sql.dart';
import 'package:freshBakes/core/helpers/shared_prefrences.dart';
import 'package:freshBakes/core/utils/app_colors.dart';
import 'package:freshBakes/features/addresses/domain/use_cases/get_user_address_uc.dart';
import 'package:freshBakes/features/addresses/presentation/widgets/add_new_address_bottom_sheet.dart';
import 'package:freshBakes/features/home/domain/entities/products_entity.dart';
import 'package:freshBakes/features/home/domain/use_cases/get_products_uc.dart';
import 'package:freshBakes/features/home/presentation/widgets/time_restriction_dialog_widget.dart';
import 'package:freshBakes/features/on_boarding/domain/entities/setting_entity.dart';
import 'package:freshBakes/injection_container.dart';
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

  Map<String, int> addedToCart = {};  // Store product ID and its quantity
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
        // Check if the product exists in the cart
        final cartProduct = cartProducts.firstWhere(
              (cartProduct) => cartProduct.id == product.id,
         );

        if (cartProduct != null) {
          // If product is found, store its quantity
          addedToCart[product.id.toString()] = cartProduct.quantity ?? 0;
        } else {
          // If the product is not in the cart, set the quantity to 0
          addedToCart[product.id.toString()] = 0;
        }
      }
    }
  }



  // Method to increase the quantity of a product
  void increaseQuantity(ProductEntity product) {
    final productId = product.id.toString();
    final currentQuantity = addedToCart[productId] ?? 0;

    // Increase quantity by 1
    addedToCart[productId] = currentQuantity + 1;

    // Update the cart database with the new quantity
    cartDatabase.updateProductQuantity(product.id, currentQuantity + 1);
      updateCartBadgeCount();

    emit(HomeProductUpdated()); // Emit the updated state
  }
  void increaseQuantityById(int productId) {
    final currentQuantity = addedToCart[productId.toString()] ?? 0;

    // Increase quantity by 1
    addedToCart[productId.toString()] = currentQuantity + 1;

    // Update the cart database with the new quantity
    cartDatabase.updateProductQuantity(productId, currentQuantity + 1);

    updateCartBadgeCount();

    emit(HomeProductUpdated()); // Emit the updated state
  }
  void decreaseQuantityById(int productId) {
    final currentQuantity = addedToCart[productId.toString()] ?? 0;

    if (currentQuantity > 1) {
      // Decrease quantity by 1
      addedToCart[productId.toString()] = currentQuantity - 1;

      // Update the cart database with the new quantity
      cartDatabase.updateProductQuantity(productId, currentQuantity - 1);

    } else if (currentQuantity == 1) {
      // If quantity is 1, remove the item from the cart
      removeFromCartById(productId);
    }

    updateCartBadgeCount();

    emit(HomeProductUpdated()); // Emit the updated state
  }

  // Method to decrease the quantity of a product
  void decreaseQuantity(ProductEntity product) {
    final productId = product.id.toString();
    final currentQuantity = addedToCart[productId] ?? 0;

     if (currentQuantity > 1) {
      addedToCart[productId] = currentQuantity - 1;
        updateCartBadgeCount();

       cartDatabase.updateProductQuantity(product.id, currentQuantity - 1);
    } else if (currentQuantity == 1) {

      removeFromCart(product);
    }

    emit(HomeProductUpdated()); // Emit the updated state
  }

  // Method to remove a product from the cart
  void removeFromCart(ProductEntity product) {
    final productId = product.id.toString();

    // Remove the product from the map
    addedToCart.remove(productId);

    // Remove the product from the cart database
    cartDatabase.deleteProduct(product.id);
    updateCartBadgeCount();

    emit(HomeProductUpdated()); // Emit the updated state
  }
  void removeFromCartById(int product) {
    final productId = (product.toString());

    // Remove the product from the map
    addedToCart.remove(productId);

    // Remove the product from the cart database
    cartDatabase.deleteProduct(product);
    updateCartBadgeCount();

    emit(HomeProductUpdated()); // Emit the updated state
  }
  void clearCart() {
    addedToCart.clear(); // Clear the map to remove all items
    cartDatabase.clearCart(); // Assuming this method clears the cart database
    updateCartBadgeCount();
    emit(HomeProductUpdated()); // Emit the updated state
  }

  // Existing method to toggle product in the cart
  Future<void> toggleAddToCart(ProductEntity product, BuildContext context) async {
    final productId = product.id.toString();

    if (!isOrderAllowed) {
      showTimeRestrictionDialog(context);
      return;
    }

    final currentQuantity = addedToCart[productId] ?? 0;

    if (currentQuantity == 0) {
      // If product is not in the cart, add it with quantity 1
      await cartDatabase.insertProduct(product);
      addedToCart[productId] = 1; // Set the initial quantity to 1
    } else {
      // If the product is already in the cart, update its quantity
      await cartDatabase.insertProduct(product);  // This will update the quantity
      addedToCart[productId] = currentQuantity + 1; // Increment quantity
    }

    // After updating the cart, update the badge count and UI state
    await updateCartBadgeCount();
    emit(HomeProductUpdated());
  }



  Future<void> updateCartBadgeCount() async {
    final cartProducts = await cartDatabase.getAllCartProducts();

    // Count unique products in the cart
    int uniqueProductCount = cartProducts.length;

    badgeCount = uniqueProductCount; // Update badge count to reflect the number of unique products
    emit(HomeProductUpdated()); // Emit updated state to rebuild UI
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
      // 🔹 Fetch time-only strings from cache (format expected: "HH:mm")
      final dayStartString = await getIt<CacheHelper>().getData(key: AppLocalCacheKey.dayStart);
      final dayEndString = await getIt<CacheHelper>().getData(key: AppLocalCacheKey.dayEnd);

      if (dayStartString == null || dayEndString == null) {
        log("⚠️ Missing time values: dayStart=$dayStartString, dayEnd=$dayEndString");
        return false;
      }

      // 🔹 Parse time strings to DateTime objects (just hour and minute, dummy date)
      final dayStartParts = dayStartString.split(":");
      final dayEndParts = dayEndString.split(":");

      final timeStart = DateTime(0, 1, 1, int.parse(dayStartParts[0]), int.parse(dayStartParts[1]));
      final timeEnd = DateTime(0, 1, 1, int.parse(dayEndParts[0]), int.parse(dayEndParts[1]));

      final now = DateTime.now();
      log("🕐 Current time: $now");

      // 🔹 Build today’s full start and end times
      final todayStart = _combineDateAndTime(now, timeStart);
      final todayEndRaw = _combineDateAndTime(now, timeEnd);
      final todayEnd = todayEndRaw.isBefore(todayStart)
          ? todayEndRaw.add(const Duration(days: 1))
          : todayEndRaw;

      log("📍 Today startTime: $todayStart");
      log("📍 Today endTime: $todayEnd");

      // 🔍 Check current time in today’s window
      if (now.isAfter(todayStart) && now.isBefore(todayEnd)) {
        final timeLeft = todayEnd.difference(now);
        log("✅ Order allowed in today's window. ⏳ Time left: ${timeLeft.inMinutes} minutes");
        return true;
      }

      // 🔁 Check yesterday’s window if current time is before today’s start
      if (now.isBefore(todayStart)) {
        log("🔁 Checking yesterday's window...");

        final yesterday = now.subtract(const Duration(days: 1));
        final yesterdayStart = _combineDateAndTime(yesterday, timeStart);
        final yesterdayEndRaw = _combineDateAndTime(yesterday, timeEnd);
        final yesterdayEnd = yesterdayEndRaw.isBefore(yesterdayStart)
            ? yesterdayEndRaw.add(const Duration(days: 1))
            : yesterdayEndRaw;

        log("📍 Yesterday startTime: $yesterdayStart");
        log("📍 Yesterday endTime: $yesterdayEnd");

        if (now.isAfter(yesterdayStart) && now.isBefore(yesterdayEnd)) {
          final timeLeft = yesterdayEnd.difference(now);
          log("✅ Order allowed in yesterday's window. ⏳ Time left: ${timeLeft.inMinutes} minutes");
          return true;
        }

        log("❌ Not in yesterday's window.");
      } else {
        log("❌ Current time is after today's endTime.");
      }

      log("🔒 Order not allowed at this time.");
      return false;

    } catch (e) {
      log("❌ Exception while checking order time: $e");
      return false;
    }
  }

  /// Combines a specific date with the hour and minute from [timeOnly]
  DateTime _combineDateAndTime(DateTime baseDate, DateTime timeOnly) {
    return DateTime(
      baseDate.year,
      baseDate.month,
      baseDate.day,
      timeOnly.hour,
      timeOnly.minute,
    );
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
        await checkOrderTime();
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
  void setAddedToCart(int productId, bool isAdded) {
    if (isAdded) {
      // Set the quantity to 1 when the product is added to the cart
      addedToCart[productId.toString()] = 1;
    } else {
      // If the product is not added, set the quantity to 0
      addedToCart[productId.toString()] = 0;
    }

    emit(HomeProductUpdated());  // Emit updated state to rebuild the UI
  }

}