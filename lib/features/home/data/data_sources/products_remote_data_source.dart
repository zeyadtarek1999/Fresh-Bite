import 'dart:developer';

import 'package:freshBakes/core/api/api_consumer.dart';
import 'package:freshBakes/core/api/end_points.dart';
import 'package:freshBakes/features/home/data/models/product_model.dart';

abstract class ProductsRemoteDataSource {
  Future<List<CategoryWithProductsModel>> fetchAllProducts();
}

class ProductsRemoteDataSourceImpl implements ProductsRemoteDataSource {
  final ApiConsumer client;

  ProductsRemoteDataSourceImpl({required this.client});

  @override
  Future<List<CategoryWithProductsModel>> fetchAllProducts() async {
    try {
      final response = await client.get(
        '${EndPoints.baseUrl}${EndPoints.products}',
      );

      log('[API Response] Products: $response');

      final List<dynamic> dataList = response['data'];

      final productsList = dataList
          .map((categoryJson) => CategoryWithProductsModel.fromJson(categoryJson))
          .toList();

      return productsList;
    } catch (error, stackTrace) {
      log('[API Error] Failed to fetch products: $error\n$stackTrace');
      rethrow;
    }
  }
}
