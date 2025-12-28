import 'package:bloc/bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:FreshBite/config/routes/app_routes.dart';
import 'package:FreshBite/core/app_constants/local_cache_keys.dart';
import 'package:FreshBite/core/enum/alert_enum.dart';
import 'package:FreshBite/core/helpers/cart_sql.dart';
import 'package:FreshBite/core/helpers/shared_prefrences.dart';
import 'package:FreshBite/core/services/alert_service.dart';
import 'package:FreshBite/features/addresses/presentation/manager/addresses_cubit.dart';
import 'package:FreshBite/features/cart/data/models/cart_item.dart';
import 'package:FreshBite/features/cart/domain/entities/order_entity.dart';
import 'package:FreshBite/features/cart/domain/use_cases/make_order_uc.dart';
import 'package:FreshBite/features/cart/presentation/widgets/minimum_order_dialog.dart';
import 'package:FreshBite/features/home/domain/entities/products_entity.dart';
import 'package:FreshBite/features/home/presentation/manager/home_cubit.dart';
import 'package:FreshBite/generated/locale_keys.g.dart';
import 'package:FreshBite/injection_container.dart';
import 'package:meta/meta.dart';

part 'cart_state.dart';

class CartCubit extends Cubit<CartState> {

  final CartDatabaseService _cartDb;
  final MakeOrderUseCase _makeOrderUseCase;
  final List<CartItem> _cartItems = [];
  OrderEntity? orderDetails;

  CartCubit({
    required CartDatabaseService cartDb,
    required MakeOrderUseCase makeOrderUseCase,
  })  : _cartDb = cartDb,
        _makeOrderUseCase = makeOrderUseCase,
        super(CartInitial()) {
    loadCartItemsFromDatabase();
  }

  List<CartItem> get cartItems => List.unmodifiable(_cartItems);
  OrderEntity? get currentOrder => orderDetails;

  // Load Cart items from the database
  Future<void> loadCartItemsFromDatabase() async {
    if (!isClosed) emit(CartItemsLoading());

    try {
      final products = await _cartDb.getAllCartProducts();

      _cartItems
        ..clear()
        ..addAll(products.map((product) => CartItem(
          id: product.id.toString(),
          name: product.name,
          price: product.price.toDouble(),
          imageUrl: product.image,
          quantity: product.quantity ?? 1,  // Ensure we use the correct quantity
        )));

      if (!isClosed) emit(CartUpdated());
    } catch (e) {
      if (!isClosed) emit(CartError(LocaleKeys.failedToLoadCartItems.tr()));
    }
  }

  // Add a product to the cart
  Future<void> addProductToCart(ProductEntity product) async {
    final exists = _cartItems.any((item) => item.id == product.id.toString());
    if (!exists) {
      await _cartDb.insertProduct(product);
      _cartItems.add(CartItem(
        id: product.id.toString(),
        name: product.name,
        price: product.price.toDouble(),
        imageUrl: product.image,
        quantity: 1,  // Set quantity to 1 when adding a new product
      ));
      if (!isClosed) emit(CartUpdated());
    } else {
      // If product is already in the cart, just increase quantity
      increaseQuantity(product.id.toString());
    }
  }

  // Increase product quantity
  void increaseQuantity(String id) {
    final item = _cartItems.firstWhere((item) => item.id == id);
    item.quantity++;
    _cartDb.updateProductQuantity(int.parse(item.id), item.quantity);
    getIt<HomeCubit>().updateCartBadgeCount();
    getIt<HomeCubit>().increaseQuantityById(int.parse(item.id));

    if (!isClosed) emit(CartUpdated());
  }

  // Decrease product quantity
  void decreaseQuantity(String id) {
    final item = _cartItems.firstWhere((item) => item.id == id);
    if (item.quantity > 1) {
      item.quantity--;
      _cartDb.updateProductQuantity(int.parse(item.id), item.quantity);
      getIt<HomeCubit>().updateCartBadgeCount();
      getIt<HomeCubit>().decreaseQuantityById(int.parse(item.id));

      if (!isClosed) emit(CartUpdated());
    }
  }

  // Remove an item from the cart
  Future<void> removeItem(String id) async {
    await _cartDb.deleteProduct(int.parse(id));
    _cartItems.removeWhere((item) => item.id == id);
    if (!isClosed) emit(CartUpdated());
  }

  // Checkout or place an order
  Future<void> makeOrder(int addressId, BuildContext context, {String? notes}) async {
    if (_cartItems.isEmpty) {
      if (!isClosed) emit(CartError(LocaleKeys.cartIsEmpty.tr()));
      return;
    }

    final products = _cartItems
        .map((item) => {'id': int.parse(item.id), 'quantity': item.quantity})
        .toList();

    if (!isClosed) emit(CartLoading());

    try {
      final addresses = getIt<AddressesCubit>().addressesVariable;
      final defaultAddress = addresses.firstWhere(
            (address) => address.isDefault == 1,
        orElse: () => addresses.first,
      );

      double productCost = _cartItems.fold(0.0, (sum, item) => sum + (item.price * item.quantity));
      double? deliveryCost =  addresses.isEmpty ? 0.0 :  defaultAddress.street?.rate;
      double totalCost = productCost + deliveryCost!;

      String? minimumOrder = await getIt<CacheHelper>().getData(key: AppLocalCacheKey.minimumOrder);

      if (minimumOrder != null && productCost < double.parse(minimumOrder)) {
        if (!isClosed) emit(CartError(LocaleKeys.minimumOrderNotMet.tr()));
        showDialog(
          context: context,
          builder: (context) {
            return CustomMinimumOrderDialog(minimumOrder: minimumOrder);
          },
        );
        return;
      }

      final order = await _makeOrderUseCase.execute(
        addressId: addressId,
        products: products,
        notes: notes,
      );

      // Store the order details in orderDetails variable
      orderDetails = order;

      // Clear cart after successful order
      await _cartDb.clearCart();
      _cartItems.clear();
      getIt<HomeCubit>().clearCart( );

      Navigator.pushNamed(context, AppRoutes.orderDetailsScreen);
      if (!isClosed) emit(CartOrderSuccess(order));
    } catch (e) {
      if (!isClosed) emit(CartError('$e'));
      getIt<AlertService>().showAlert(
        context: context,
        title:   LocaleKeys.error.tr(),
        subtitle: e.toString(),
        status: AlertStatus.error,
      );
    }
  }
}

