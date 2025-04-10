import 'dart:developer';

import 'package:freshBakes/core/api/api_consumer.dart';
import 'package:freshBakes/features/cart/data/models/order_model.dart';

import '../../../../core/api/end_points.dart';

abstract class CartRemoteDataSource {
  Future<OrderModel> makeOrder({
    required int addressId,
    required List<Map<String, dynamic>> products,
    String? notes,
  });
}

class CartRemoteDataSourceImpl implements CartRemoteDataSource {
  final ApiConsumer client;

  CartRemoteDataSourceImpl({required this.client});

  @override
  Future<OrderModel> makeOrder({
    required int addressId,
    required List<Map<String, dynamic>> products,
    String? notes,
  }) async {
    try {
      final body = {
        'address_id': addressId,
        'payment_method': "COD",
        'products': products,
        'notes': notes ?? '',
      };

      log('[API] Making order with body: $body');

      final response = await client.post(
        '${EndPoints.baseUrl}${EndPoints.makeOrder}',
        body: body,
      );

      log('[API] Order created successfully: $response');

      return OrderModel.fromJson(response['order']);
    } catch (e, stack) {
      log('[API Error] Failed to create order: $e\n$stack');
      rethrow;
    }
  }
}
