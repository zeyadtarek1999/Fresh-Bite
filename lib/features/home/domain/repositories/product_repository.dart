// lib/features/home/domain/repositories/products_repository.dart
import 'package:FreshBite/features/home/domain/entities/products_entity.dart';

import '../entities/category_entity.dart';

abstract class ProductsRepository {
  Future<List<CategoryWithProductsEntity>> getProducts({
    int page,
    int limit,
    String? categoryId,
    String? search,
  });

  Future<List<CategoryEntityProduct>> getCategories();
}
