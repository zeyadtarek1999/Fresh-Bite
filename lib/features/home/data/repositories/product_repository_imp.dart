import 'dart:developer';

import 'package:freshBakes/features/home/data/data_sources/products_remote_data_source.dart';
import 'package:freshBakes/features/home/domain/entities/products_entity.dart';
import 'package:freshBakes/features/home/domain/repositories/product_repository.dart';

class ProductsRepositoryImpl implements ProductsRepository {
  final ProductsRemoteDataSource remoteDataSource;

  ProductsRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<CategoryWithProductsEntity>> getProducts() async {
    try {
      final models = await remoteDataSource.fetchAllProducts();

      final entities = models.map((e) => e.toEntity()).toList();

      return entities;
    } catch (e, stack) {
      log('[Repository Error] Failed to fetch products: $e\n$stack');
      rethrow;
    }
  }
}
