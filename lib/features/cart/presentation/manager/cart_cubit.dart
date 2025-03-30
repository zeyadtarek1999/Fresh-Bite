import 'package:bloc/bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:bakeHouse/config/routes/app_routes.dart';
import 'package:bakeHouse/core/app_constants/local_cache_keys.dart';
import 'package:bakeHouse/core/enum/alert_enum.dart';
import 'package:bakeHouse/core/helpers/cart_sql.dart';
import 'package:bakeHouse/core/helpers/shared_prefrences.dart';
import 'package:bakeHouse/core/services/alert_service.dart';
import 'package:bakeHouse/features/addresses/presentation/manager/addresses_cubit.dart';
import 'package:bakeHouse/features/cart/data/models/cart_item.dart';
import 'package:bakeHouse/features/cart/domain/entities/order_entity.dart';
import 'package:bakeHouse/features/cart/domain/use_cases/make_order_uc.dart';
import 'package:bakeHouse/features/cart/presentation/widgets/minimum_order_dialog.dart';
import 'package:bakeHouse/features/home/domain/entities/products_entity.dart';
import 'package:bakeHouse/generated/locale_keys.g.dart';
import 'package:bakeHouse/injection_container.dart';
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


  Future<void> loadCartItemsFromDatabase() async {
    emit(CartItemsLoading());

    try {
      final products = await _cartDb.getAllCartProducts();

      _cartItems
        ..clear()
        ..addAll(products.map((product) => CartItem(
          id: product.id.toString(),
          name: product.name,
          price: product.price.toDouble(),
          imageUrl: product.image,
          quantity: 1,
        )));

      emit(CartUpdated());
    } catch (e) {
      emit(CartError('Failed to load cart items'));
    }
  }


  Future<void> removeItem(String id) async {
    await _cartDb.deleteProduct(int.parse(id));
    _cartItems.removeWhere((item) => item.id == id);
    emit(CartUpdated());
  }

  void increaseQuantity(String id) {
    _cartItems.firstWhere((item) => item.id == id).quantity++;
    emit(CartUpdated());
  }

  void decreaseQuantity(String id) {
    final item = _cartItems.firstWhere((item) => item.id == id);
    if (item.quantity > 1) {
      item.quantity--;
      emit(CartUpdated());
    }
  }

  Future<void> refreshCart() async {
    await loadCartItemsFromDatabase();
  }

  Future<void> addProductToCart(ProductEntity product) async {
    final exists = _cartItems.any((item) => item.id == product.id.toString());
    if (!exists) {
      await _cartDb.insertProduct(product);
      _cartItems.add(CartItem(
        id: product.id.toString(),
        name: product.name,
        price: product.price.toDouble(),
        imageUrl: product.image,
        quantity: 1,
      ));
      emit(CartUpdated());
    }
  }


  Future<void> makeOrder(int addressId, BuildContext context, {String? notes}) async {
    if (_cartItems.isEmpty) {
      emit(CartError('The cart is empty.'));
      return;
    }

    final products = _cartItems
        .map((item) => {'id': int.parse(item.id), 'quantity': item.quantity})
        .toList();

    emit(CartLoading());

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

      if (minimumOrder != null && totalCost < double.parse(minimumOrder)) {
        emit(CartError('Minimum order requirement not met'));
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

      /// Store the order details in orderDetails variable
      orderDetails = order;

      /// Clear cart after successful order
      await _cartDb.clearCart();
      _cartItems.clear();

       Navigator.pushNamed(context, AppRoutes.orderDetailsScreen);

      emit(CartOrderSuccess(order));
    } catch (e) {
      emit(CartError('$e'));
      getIt<AlertService>().showAlert(
        context: context,
        title:   LocaleKeys.error.tr(),
        subtitle: e.toString(),
        status: AlertStatus.error,
      );
    }
  }
}

