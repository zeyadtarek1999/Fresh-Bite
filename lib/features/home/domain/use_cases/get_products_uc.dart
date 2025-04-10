import 'package:freshBakes/features/home/domain/entities/products_entity.dart';
import 'package:freshBakes/features/home/domain/repositories/product_repository.dart';

class GetProductsUseCase {
  final ProductsRepository repository;

  GetProductsUseCase(this.repository);

  Future<List<CategoryWithProductsEntity>> call() async {
    return await repository.getProducts();
  }
}
