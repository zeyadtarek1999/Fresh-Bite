import '../../data/models/product_model.dart';

class CategoryEntity {
  final int id;
  final String name;
  final int isVisible;

  CategoryEntity({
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
  int quantity;  // <-- Add the quantity field to track product quantity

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
    this.quantity = 0, // <-- Default to 0 if no quantity is specified
  });
}

class CategoryWithProductsEntity {
  final int categoryId;
  final String categoryName;
  final int categoryVisible;
  final List<ProductEntity> products;

  CategoryWithProductsEntity({
    required this.categoryId,
    required this.categoryName,
    required this.categoryVisible,
    required this.products,
  });
}


extension CategoryWithProductsModelMapper on CategoryWithProductsModel {
  CategoryWithProductsEntity toEntity() {
    return CategoryWithProductsEntity(
      categoryId: categoryId,
      categoryName: categoryName,
      categoryVisible: categoryVisible,
      products: products.map((product) => product.toEntity()).toList(),
    );
  }
}

extension ProductModelMapper on ProductModel {
  ProductEntity toEntity() {
    return ProductEntity(
      id: id,
      name: name,
      description: description,
      image: image,
      inStock: inStock,
      isVisible: isVisible,
      visibleTuesday: visibleTuesday,
      price: price,
      salePrice: salePrice,
      createdAt: createdAt,
      categories: categories.map((category) => category.toEntity()).toList(),
    );
  }
}

extension CategoryModelMapper on CategoryModel {
  CategoryEntity toEntity() {
    return CategoryEntity(
      id: id,
      name: name,
      isVisible: isVisible,
    );
  }
}
