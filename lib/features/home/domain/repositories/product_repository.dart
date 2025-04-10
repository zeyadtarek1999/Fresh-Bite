
import 'package:freshBakes/features/home/domain/entities/products_entity.dart';

abstract class ProductsRepository {
  Future<List<CategoryWithProductsEntity>> getProducts();
}
