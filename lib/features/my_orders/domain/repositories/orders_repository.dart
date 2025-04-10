import 'package:freshBakes/features/my_orders/domain/entities/orders_entity.dart';

abstract class MyOrdersRepository {
  Future<OrdersWithPaginationEntity> fetchOrders({required int page, required int limit});
}
