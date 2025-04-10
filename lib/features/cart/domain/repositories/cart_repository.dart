import 'package:freshBakes/features/cart/domain/entities/order_entity.dart';

abstract class CartRepository {
  Future<OrderEntity> makeOrder({
    required int addressId,
    required List<Map<String, dynamic>> products,
    String? notes,
  });
}
