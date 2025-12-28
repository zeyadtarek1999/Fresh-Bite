// lib/features/home/domain/use_cases/get_products_uc.dart
import 'package:FreshBite/features/home/domain/entities/products_entity.dart';

import '../repositories/product_repository.dart';

class GetProductsUseCase {
  final ProductsRepository repository;
  GetProductsUseCase(this.repository);

  Future<List<CategoryWithProductsEntity>> call({
    int page = 1,
    int limit = 20,
    String? categoryId,
    String? search,
  }) {
    return repository.getProducts(
      page: page,
      limit: limit,
      categoryId: categoryId,
      search: search,
    );
  }
}
