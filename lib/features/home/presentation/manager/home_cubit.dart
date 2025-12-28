// lib/features/home/presentation/manager/home_cubit.dart
import 'dart:developer';
import 'package:bloc/bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:FreshBite/core/enum/alert_enum.dart';
import 'package:FreshBite/core/helpers/cart_sql.dart';
import 'package:FreshBite/core/helpers/shared_prefrences.dart';
import 'package:FreshBite/core/utils/app_colors.dart';
import 'package:FreshBite/features/addresses/domain/entities/user_address_entity.dart';
import 'package:FreshBite/features/addresses/domain/use_cases/get_user_address_uc.dart';
import 'package:FreshBite/features/addresses/presentation/widgets/add_new_address_bottom_sheet.dart';
import 'package:FreshBite/features/home/domain/entities/category_entity.dart';
import 'package:FreshBite/features/home/domain/entities/products_entity.dart';
import 'package:FreshBite/features/home/domain/use_cases/get_categories_uc.dart';
import 'package:FreshBite/features/home/domain/use_cases/get_products_uc.dart';
import 'package:FreshBite/features/home/presentation/widgets/time_restriction_dialog_widget.dart';
import 'package:FreshBite/features/on_boarding/domain/entities/setting_entity.dart';
import 'package:FreshBite/features/on_boarding/presentation/pages/on_boarding_screen.dart';
import 'package:FreshBite/generated/locale_keys.g.dart';
import 'package:FreshBite/injection_container.dart';

import '../../../../core/app_constants/local_cache_keys.dart';
import '../../../../core/services/alert_service.dart';
import '../../../on_boarding/domain/use_cases/get_setting_data_uc.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final GetProductsUseCase getProductsUseCase;
  final GetCategoriesUseCase getCategoriesUseCase;
  final GetUserAddressesUseCase getUserAddressesUseCase;
  final GetSettingsUseCase getSettingsUseCase;

  HomeCubit({
    required this.getProductsUseCase,
    required this.getCategoriesUseCase,
    required this.getUserAddressesUseCase,
    required this.getSettingsUseCase,
  }) : super(HomeInitial());

  final CartDatabaseService cartDatabase = getIt<CartDatabaseService>();

  // Data
  List<CategoryEntityProduct> categories = [];
  List<CategoryWithProductsEntity> allProducts = [];
  List<UserAddressEntity> userAddresses = [];

  // Filters/pagination
  int currentPage = 1;
  int pageSize = 20;
  String searchQuery = '';
  int? selectedCategoryId;

  // Cart/flags
  Map<String, int> addedToCart = {};
  bool isOrderAllowed = true;
  int badgeCount = 0;
  bool _hasShownAddressBottomSheet = false;

  // Settings
  SettingsEntity? settingsEntity;

  // Init: settings -> time -> addresses -> categories -> products
  Future<void> init(BuildContext context) async {
    if (!isClosed) emit(HomeLoading());
    await fetchSettingsInternal();
    await checkOrderTimeInternal();
    await fetchUserAddresses(context);
    await fetchCategories();
    
    // Select the first category by default if categories exist
    if (categories.isNotEmpty && selectedCategoryId == null) {
      selectedCategoryId = categories.first.id;
    }
    
    await fetchProducts(
      page: 1, 
      limit: pageSize, 
      categoryId: selectedCategoryId?.toString(), 
      search: ''
    );
    await updateCartBadgeCount();
  }

  // Categories
  Future<void> fetchCategories() async {
    try {
      categories = await getCategoriesUseCase.call();

      if (!isClosed) emit(HomeProductUpdated());
    } catch (e, st) {
      log('[HomeCubit] fetchCategories error: $e\n$st');
    }
  }

// In lib/features/home/presentation/manager/home_cubit.dart

// Add fields
  bool isLoadingMore = false;
  bool hasMore = true;

// Update selectCategory2 to reset paging before refetch
  Future<void> selectCategory2(int? categoryId) async {
    if (selectedCategoryId == categoryId || isClosed) return;
    selectedCategoryId = categoryId;
    currentPage = 1;
    hasMore = true;

    if (!isClosed) {
      emit(HomeProductsLoading(selectedCategoryId: selectedCategoryId));
    }

    await fetchProducts(
      page: currentPage,
      limit: pageSize,
      categoryId: selectedCategoryId?.toString(),
      search: searchQuery,
    );
  }

// In fetchProducts (initial/refresh), compute hasMore by the returned count
  Future<void> fetchProducts({
    int? page,
    int? limit,
    String? categoryId,
    String? search,
  }) async {
    try {
      final p = page ?? currentPage;
      final l = limit ?? pageSize;
      final cid = categoryId;
      final q = search ?? searchQuery;

      final products = await getProductsUseCase.call(
        page: p,
        limit: l,
        categoryId: cid,
        search: q,
      );

      allProducts = products;
      currentPage = p;
      pageSize = l;
      searchQuery = q;

      // infer hasMore from page size of current fetch (API also exposes next_page)
      final fetchedCount = products.isNotEmpty ? products.first.products.length : 0;
      hasMore = fetchedCount >= pageSize;

      await _checkCartForProducts(products);
      if (!isClosed) emit(HomeLoaded(allProducts, selectedCategoryId: selectedCategoryId));
    } catch (e, st) {
      log('[HomeCubit] fetchProducts error: $e\n$st');
      if (!isClosed) emit(HomeError(e.toString()));
    }
  }

// New: load next page and append
  Future<void> loadMoreProducts() async {
    if (isLoadingMore || !hasMore || isClosed) return;
    isLoadingMore = true;
    if (!isClosed) emit(HomeProductUpdated()); // re-render footer spinner

    try {
      final nextPage = currentPage + 1;
      final more = await getProductsUseCase.call(
        page: nextPage,
        limit: pageSize,
        categoryId: selectedCategoryId?.toString(),
        search: searchQuery,
      );

      // Append into single “All” bucket (index 0) or initialize if empty
      if (more.isNotEmpty) {
        final added = more.first.products;
        final addedCount = added.length;
        hasMore = addedCount >= pageSize;

        if (allProducts.isEmpty) {
          allProducts = more;
        } else if (allProducts.first.categoryId == more.first.categoryId) {
          allProducts.first.products.addAll(added);
        } else {
          // Fallback: merge into first group to keep flat grid consistent
          allProducts.first.products.addAll(added);
        }

        currentPage = nextPage;
      } else {
        hasMore = false;
      }

      await _checkCartForProducts(allProducts);
      isLoadingMore = false;
      if (!isClosed) emit(HomeLoaded(allProducts, selectedCategoryId: selectedCategoryId));
    } catch (e, st) {
      isLoadingMore = false;
      log('[HomeCubit] loadMoreProducts error: $e\n$st');
      if (!isClosed) emit(HomeError(e.toString()));
    }
  }


  Future<void> _checkCartForProducts(List<CategoryWithProductsEntity> products) async {
    final cartProducts = await cartDatabase.getAllCartProducts();
    for (final category in products) {
      for (final product in category.products) {
        final match = cartProducts.where((cp) => cp.id == product.id);
        if (match.isNotEmpty) {
          addedToCart[product.id.toString()] = match.first.quantity ?? 0;
        } else {
          addedToCart[product.id.toString()] = 0;
        }
      }
    }
  }

  // Cart operations
  void increaseQuantity(ProductEntity product) {
    final productId = product.id.toString();
    final current = addedToCart[productId] ?? 0;
    addedToCart[productId] = current + 1;
    cartDatabase.updateProductQuantity(product.id, current + 1);
    updateCartBadgeCount();
    if (!isClosed) {
      emit(HomeProductUpdated());
    }
  }

  void decreaseQuantity(ProductEntity product) {
    final productId = product.id.toString();
    final current = addedToCart[productId] ?? 0;
    if (current > 1) {
      addedToCart[productId] = current - 1;
      cartDatabase.updateProductQuantity(product.id, current - 1);
    } else if (current == 1) {
      removeFromCart(product);
    }
    updateCartBadgeCount();
    if (!isClosed) {
      emit(HomeProductUpdated());
    }
  }

  void increaseQuantityById(int productId) {
    final current = addedToCart[productId.toString()] ?? 0;
    addedToCart[productId.toString()] = current + 1;
    cartDatabase.updateProductQuantity(productId, current + 1);
    updateCartBadgeCount();
    if (!isClosed) {
      emit(HomeProductUpdated());
    }
  }

  void decreaseQuantityById(int productId) {
    final current = addedToCart[productId.toString()] ?? 0;
    if (current > 1) {
      addedToCart[productId.toString()] = current - 1;
      cartDatabase.updateProductQuantity(productId, current - 1);
    } else if (current == 1) {
      removeFromCartById(productId);
    }
    updateCartBadgeCount();
    if (!isClosed) {
      emit(HomeProductUpdated());
    }
  }


  void removeFromCart(ProductEntity product) {
    final productId = product.id.toString();
    addedToCart.remove(productId);
    cartDatabase.deleteProduct(product.id);
    updateCartBadgeCount();
    if (!isClosed) emit(HomeProductUpdated());
  }

  void removeFromCartById(int product) {
    final productId = product.toString();
    addedToCart.remove(productId);
    cartDatabase.deleteProduct(product);
    updateCartBadgeCount();
    if (!isClosed) emit(HomeProductUpdated());
  }

  void clearCart() {
    addedToCart.clear();
    cartDatabase.clearCart();
    updateCartBadgeCount();
    if (!isClosed) emit(HomeProductUpdated());
  }

  Future<void> toggleAddToCart(ProductEntity product, BuildContext context) async {
    final productId = product.id.toString();
    if (!isOrderAllowed) {
      showTimeRestrictionDialog(context);
      return;
    }
    final current = addedToCart[productId] ?? 0;
    if (current == 0) {
      await cartDatabase.insertProduct(product);
      addedToCart[productId] = 1;
    } else {
      await cartDatabase.insertProduct(product);
      addedToCart[productId] = current + 1;
    }
    await updateCartBadgeCount();
    if (!isClosed) emit(HomeProductUpdated());
  }

  // Badge count
  Future<void> updateCartBadgeCount() async {
    final cartProducts = await cartDatabase.getAllCartProducts();
    badgeCount = cartProducts.length;
    if (!isClosed) {
      emit(HomeProductUpdated());
    }
  }


  // Time window
  Future<void> checkOrderTime() async {
    isOrderAllowed = await canPlaceOrder();
    if (!isClosed) emit(HomeProductUpdated());
  }

  Future<bool> canPlaceOrder() async {
    try {
      final dayStartString = await getIt<CacheHelper>().getData(key: AppLocalCacheKey.dayStart);
      final dayEndString = await getIt<CacheHelper>().getData(key: AppLocalCacheKey.dayEnd);
      if (dayStartString == null || dayEndString == null) return false;

      final startParts = dayStartString.split(':');
      final endParts = dayEndString.split(':');
      final timeStart = DateTime(0, 1, 1, int.parse(startParts[0]), int.parse(startParts[1]));
      final timeEnd = DateTime(0, 1, 1, int.parse(endParts[0]), int.parse(endParts[1]));
      final now = DateTime.now();

      final todayStart = _combineDateAndTime(now, timeStart);
      final todayEndRaw = _combineDateAndTime(now, timeEnd);
      final todayEnd = todayEndRaw.isBefore(todayStart) ? todayEndRaw.add(const Duration(days: 1)) : todayEndRaw;

      if (now.isAfter(todayStart) && now.isBefore(todayEnd)) return true;

      if (now.isBefore(todayStart)) {
        final yesterday = now.subtract(const Duration(days: 1));
        final yStart = _combineDateAndTime(yesterday, timeStart);
        final yEndRaw = _combineDateAndTime(yesterday, timeEnd);
        final yEnd = yEndRaw.isBefore(yStart) ? yEndRaw.add(const Duration(days: 1)) : yEndRaw;
        if (now.isAfter(yStart) && now.isBefore(yEnd)) return true;
      }
      return false;
    } catch (_) {
      return false;
    }
  }

  DateTime _combineDateAndTime(DateTime baseDate, DateTime timeOnly) {
    return DateTime(baseDate.year, baseDate.month, baseDate.day, timeOnly.hour, timeOnly.minute);
  }

  void showTimeRestrictionDialog(BuildContext context) {
    showDialog(context: context, builder: (BuildContext context) => const TimeRestrictionDialog());
  }

  // Addresses
  Future<void> fetchUserAddresses(BuildContext context, {bool forceShowBottomSheet = false}) async {
    try {
      final addresses = await getUserAddressesUseCase.execute();
      userAddresses = addresses;
      if (!isClosed) {
        emit(HomeAddressesUpdated(addresses));
      }
      if (userAddresses.isEmpty && context.mounted && (!_hasShownAddressBottomSheet || forceShowBottomSheet)) {
        _hasShownAddressBottomSheet = true;
        showNoAddressesBottomSheet(context);
      }
    } catch (e) {
      if (!isClosed) emit(HomeError('${LocaleKeys.failedToFetchAddresses.tr()}: $e'));
    }
  }

  void showNoAddressesBottomSheet(BuildContext context) {
    showModalBottomSheet(
      backgroundColor: AppColors.white,
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
      ),
      builder: (BuildContext context) {
        return AddNewAddressBottomSheet(userAddresses: userAddresses);
      },
    );
  }

  // Settings
  Future<void> fetchSettingsInternal() async {
    try {
      settingsEntity = await getSettingsUseCase();
      if (settingsEntity != null) {
        await _saveSettingsToCache(settingsEntity!);
      } else {
        if (!isClosed) emit(HomeError(LocaleKeys.settingsDataNull.tr()));
      }
    } catch (error, stackTrace) {
      log('[OnBoarding] Failed to fetch settings data: $error\nStackTrace: $stackTrace');
      if (!isClosed) emit(HomeError(error.toString()));
    }
  }

  Future<void> checkRoleAndNavigate(BuildContext context) async {
    final role = await getIt<CacheHelper>().getData(key: AppLocalCacheKey.role);
    if (role != 'client') {
      await getIt<CacheHelper>().removeData(key: AppLocalCacheKey.role);
      await getIt<CacheHelper>().removeData(key: AppLocalCacheKey.token);
      await getIt<CacheHelper>().removeData(key: AppLocalCacheKey.userId);
      if (context.mounted) {
        getIt<AlertService>().showAlert(
          context: context,
          title: LocaleKeys.error.tr(),
          subtitle: LocaleKeys.appForClientsOnly.tr(),
          status: AlertStatus.error,
        );
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) =>   OnBoardingScreen()),
              (route) => false,
        );
      }
    }
  }

  Future<void> _saveSettingsToCache(SettingsEntity settings) async {
    try {
      await getIt<CacheHelper>().saveData(key: AppLocalCacheKey.dayStart, val: settings.dayStart ?? '');
      await getIt<CacheHelper>().saveData(key: AppLocalCacheKey.dayEnd, val: settings.dayEnd ?? '');
      await getIt<CacheHelper>().saveData(key: AppLocalCacheKey.minimumOrder, val: settings.minimumOrder ?? '');
      await getIt<CacheHelper>().saveData(key: AppLocalCacheKey.customerServiceNumber, val: settings.customerServiceNumber ?? '');
    } catch (_) {}
  }

  Future<void> checkOrderTimeInternal() async {
    isOrderAllowed = await canPlaceOrder();
  }
}
