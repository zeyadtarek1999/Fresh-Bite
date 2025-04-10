import 'dart:developer';

import 'package:freshBakes/features/cart/data/data_sources/cart_remote_data_source.dart';
import 'package:freshBakes/features/cart/domain/entities/order_entity.dart';
import 'package:freshBakes/features/cart/domain/repositories/cart_repository.dart';

class CartRepositoryImpl implements CartRepository {
  final CartRemoteDataSource remoteDataSource;

  CartRepositoryImpl({required this.remoteDataSource});

  @override
  Future<OrderEntity> makeOrder({
    required int addressId,
    required List<Map<String, dynamic>> products,
    String? notes,
  }) async {
    try {
      final model = await remoteDataSource.makeOrder(
        addressId: addressId,
        products: products,
        notes: notes,
      );

      return model.toEntity();
    } catch (e, stack) {
      log('[Repository Error] makeOrder failed: $e\n$stack');
      rethrow;
    }
  }
}
