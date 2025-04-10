import 'dart:developer';
import 'package:freshBakes/features/my_orders/data/data_sources/order_remote_data_source.dart';
import 'package:freshBakes/features/my_orders/domain/entities/orders_entity.dart'; // Use entities
import 'package:freshBakes/features/my_orders/domain/repositories/orders_repository.dart';

class MyOrdersRepositoryImpl implements MyOrdersRepository {
  final MyOrderRemoteDataSource remoteDataSource;

  MyOrdersRepositoryImpl({required this.remoteDataSource});

  @override
  Future<OrdersWithPaginationEntity> fetchOrders({required int page, required int limit}) async {
    try {
       final ordersWithPagination = await remoteDataSource.fetchOrders(page, limit);
      return ordersWithPagination; // Return the OrdersWithPaginationEntity

    } catch (e, stackTrace) {
      log('[Repository Error] Failed to fetch orders: $e\n$stackTrace');
      rethrow; // Rethrow the error to handle it later in the service
    }
  }
}
