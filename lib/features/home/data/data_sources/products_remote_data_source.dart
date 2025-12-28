// lib/features/home/data/data_sources/products_remote_data_source.dart
import 'dart:developer';
import 'package:FreshBite/core/api/api_consumer.dart';
import 'package:FreshBite/core/api/end_points.dart';
import 'package:FreshBite/features/home/data/models/product_model.dart';

import '../models/categories_model.dart';

abstract class ProductsRemoteDataSource {
  Future<List<CategoryWithProductsModel>> fetchAllProducts({
    int page,
    int limit,
    String? categoryId,
    String? search,
  });

  Future<List<CategoryModelProduct>> fetchCategories();
}

class ProductsRemoteDataSourceImpl implements ProductsRemoteDataSource {
  final ApiConsumer client;
  ProductsRemoteDataSourceImpl({required this.client});

  @override
  Future<List<CategoryWithProductsModel>> fetchAllProducts({
    int page = 1,
    int limit = 20,
    String? categoryId,
    String? search,
  }) async {
    try {
      final query = <String, String>{
        'page': page.toString(),
        'limit': limit.toString(),
        'category_id': (categoryId ?? '1'),
        'search': (search ?? ''),
      };

      final uri = Uri.parse('${EndPoints.baseUrl}${EndPoints.products}')
          .replace(queryParameters: query);

      final response = await client.get(uri.toString());

      log('[API Response] Products: $response');

      final data = response['data'];
      if (data is! Map<String, dynamic>) {
        throw const FormatException('Unexpected response: data is not an object');
      }

      final productsJson = (data['products'] as List?) ?? const [];
      final products = productsJson
          .cast<Map<String, dynamic>>()
          .map(ProductModel.fromJson)
          .toList();

      final int parsedCategoryId =
      categoryId != null ? (int.tryParse(categoryId) ?? 0) : 0;

      return [
        CategoryWithProductsModel(
          categoryId: parsedCategoryId,
          categoryName: 'All',
          categoryVisible: 1,
          products: products,
        ),
      ];
    } catch (error, stackTrace) {
      log('[API Error] Failed to fetch products: $error\n$stackTrace');
      rethrow;
    }
  }

  @override
  Future<List<CategoryModelProduct>> fetchCategories() async {
    try {
      final response = await client.get(
        '${EndPoints.baseUrl}${EndPoints.categoriesProduct}',
      );

      log('[API Response] Categories: $response');


      final data = response['data'];
      if (data is! List) {
        throw const FormatException('Unexpected categories response: data is not a list');
      }

      final list = data.cast<Map<String, dynamic>>();
      return list.map(CategoryModelProduct.fromJson).toList();
    } catch (error, stackTrace) {
      log('[API Error] Failed to fetch categories: $error\n$stackTrace');
      rethrow;
    }
  }
}
