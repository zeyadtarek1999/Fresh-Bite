// lib/features/home/domain/use_cases/get_categories_uc.dart
import 'package:FreshBite/features/home/domain/entities/category_entity.dart';

import '../repositories/product_repository.dart';

class GetCategoriesUseCase {
  final ProductsRepository repository;
  GetCategoriesUseCase(this.repository);

  Future<List<CategoryEntityProduct>> call() {
    return repository.getCategories();
  }
}
