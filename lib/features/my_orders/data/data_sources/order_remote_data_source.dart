import 'dart:developer';
import 'package:freshBakes/core/api/api_consumer.dart';
import 'package:freshBakes/core/api/end_points.dart';
import 'package:freshBakes/features/my_orders/data/models/orders_model.dart';
import 'package:freshBakes/features/my_orders/domain/entities/orders_entity.dart';

abstract class MyOrderRemoteDataSource {
  Future<OrdersWithPaginationModel> fetchOrders(int page, int limit);
}

class MyOrderRemoteDataSourceImpl implements MyOrderRemoteDataSource {
  final ApiConsumer client;

  MyOrderRemoteDataSourceImpl({required this.client});

  @override
  Future<OrdersWithPaginationModel> fetchOrders(int page, int limit) async {
    try {
      final response = await client.get(
        '${EndPoints.baseUrl}${EndPoints.myOrder}?page=$page&limit=$limit',
      );

      log('[API Response] Orders: $response');

      // Check if 'data' and 'orders' are not null before accessing
      if (response['data'] != null && response['data']['orders'] != null) {
        // Access the orders and pagination data
        final orders = response['data']['orders'];
        final pagination = response['data']['pagination'];

        // Log orders and pagination to the console
        log('[API Orders]: $orders');
        log('[API Pagination]: $pagination');

        // Return OrdersWithPaginationModel from JSON response
        return OrdersWithPaginationModel.fromJson(response);
      } else {
        throw Exception('Invalid response structure: Missing data or orders');
      }
    } catch (error, stackTrace) {
      log('[API Error] Failed to fetch orders: $error\n$stackTrace');
      rethrow;
    }
  }
}
