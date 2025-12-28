// lib/features/home/domain/entities/category_entity.dart

import '../../data/models/categories_model.dart';

class CategoryEntityProduct extends CategoryModelProduct {
  CategoryEntityProduct({
    required super.id,
    required super.name,
    required super.image,
    required super.icon,
    required super.isVisible,
  });

  factory CategoryEntityProduct.fromModel(CategoryModelProduct m) => CategoryEntityProduct(
    id: m.id,
    name: m.name,
    image: m.image,
    icon: m.icon,
    isVisible: m.isVisible,
  );

  CategoryModelProduct toModel() => CategoryModelProduct(
    id: id,
    name: name,
    image: image,
    icon: icon,
    isVisible: isVisible,
  );
}
