import 'dart:developer';

import 'package:freshBakes/features/my_orders/domain/entities/orders_entity.dart'; // Use entities
import 'package:freshBakes/features/my_orders/domain/repositories/orders_repository.dart';

class FetchOrdersUseCase {
  final MyOrdersRepository repository;

  FetchOrdersUseCase({required this.repository});

  Future<OrdersWithPaginationEntity> execute({required int page, required int limit}) async {
    try {
       return await repository.fetchOrders(page: page, limit: limit);
    } catch (e, stackTrace) {
      log('[UseCase Error] Failed to fetch orders: $e\n$stackTrace');
      rethrow;
    }
  }
}
