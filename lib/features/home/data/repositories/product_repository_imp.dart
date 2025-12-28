// lib/features/home/data/repositories/products_repository_impl.dart
import 'dart:developer';
import 'package:FreshBite/features/home/data/data_sources/products_remote_data_source.dart';
 import 'package:FreshBite/features/home/domain/entities/products_entity.dart';
import 'package:FreshBite/features/home/domain/entities/category_entity.dart';

import '../../domain/repositories/product_repository.dart';
import '../models/categories_model.dart';

class ProductsRepositoryImpl implements ProductsRepository {
  final ProductsRemoteDataSource remoteDataSource;
  ProductsRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<CategoryWithProductsEntity>> getProducts({
    int page = 1,
    int limit = 20,
    String? categoryId,
    String? search,
  }) async {
    try {
      final models = await remoteDataSource.fetchAllProducts(
        page: page,
        limit: limit,
        categoryId: categoryId,
        search: search,
      );
      return models.map((m) => m.toEntity()).toList();
    } catch (e, stack) {
      log('[Repository Error] Failed to fetch products: $e\n$stack');
      rethrow;
    }
  }


  @override
  Future<List<CategoryEntityProduct>> getCategories() async {
    try {
      final List<CategoryModelProduct> models = await remoteDataSource.fetchCategories();

       return models.map((m) => CategoryEntityProduct.fromModel(m)).toList();

    } catch (e, stack) {
      log('[Repository Error] Failed to fetch categories: $e\n$stack');
      rethrow;
    }
  }

}
