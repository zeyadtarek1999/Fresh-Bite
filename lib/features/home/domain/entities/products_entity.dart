// lib/features/home/domain/entities/products_entity.dart

class CategoryEntity {
  final int id;
  final String name;
  final int isVisible;

  const CategoryEntity({
    required this.id,
    required this.name,
    required this.isVisible,
  });
}

class ProductEntity {
  final int id;
  final String name;
  final String description;
  final String image;
  final int inStock;
  final int isVisible;
  final int visibleTuesday;
  final int price;
  final double? salePrice;
  final String createdAt;
  final List<CategoryEntity> categories;
  int quantity;

  ProductEntity({
    required this.id,
    required this.name,
    required this.description,
    required this.image,
    required this.inStock,
    required this.isVisible,
    required this.visibleTuesday,
    required this.price,
    this.salePrice,
    required this.createdAt,
    required this.categories,
    this.quantity = 0,
  });
}

class CategoryWithProductsEntity {
  final int categoryId;
  final String categoryName;
  final int categoryVisible;
  final List<ProductEntity> products;

  const CategoryWithProductsEntity({
    required this.categoryId,
    required this.categoryName,
    required this.categoryVisible,
    required this.products,
  });
}
