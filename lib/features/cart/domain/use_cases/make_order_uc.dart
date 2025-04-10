import 'package:freshBakes/features/cart/domain/entities/order_entity.dart';
import 'package:freshBakes/features/cart/domain/repositories/cart_repository.dart';

class MakeOrderUseCase {
  final CartRepository repository;

  MakeOrderUseCase(this.repository);

  Future<OrderEntity> execute({
    required int addressId,
    required List<Map<String, dynamic>> products,
    String? notes,
  }) {
    return repository.makeOrder(
      addressId: addressId,
      products: products,
      notes: notes,
    );
  }
}
