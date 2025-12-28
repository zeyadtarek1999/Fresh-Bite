// lib/features/home/data/models/product_model.dart
import 'package:FreshBite/features/home/domain/entities/products_entity.dart';

class CategoryModel extends CategoryEntity {
  final String image; // optional in API
  final String icon;  // optional in API

  CategoryModel({
    required super.id,
    required super.name,
    required super.isVisible,
    this.image = '',
    this.icon = '',
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'] as int,
      name: (json['name'] ?? '') as String,
      isVisible: (json['is_visible'] ?? 0) as int,
      image: (json['image'] ?? '') as String,
      icon: (json['icon'] ?? '') as String,
    );
  }

  CategoryEntity toEntity() {
    return CategoryEntity(
      id: id,
      name: name,
      isVisible: isVisible,
    );
  }
}

class ProductModel {
  final int id;
  final String name;
  final String description;
  final String image;
  final int inStock;
  final int isVisible;
  final int visibleTuesday;
  final int price;          // API returns integer
  final double? salePrice;  // nullable, may be number or string or null
  final String createdAt;   // keep as ISO string to match entity
  final List<CategoryModel> categories;

  ProductModel({
    required this.id,
    required this.name,
    required this.description,
    required this.image,
    required this.inStock,
    required this.isVisible,
    required this.visibleTuesday,
    required this.price,
    required this.salePrice,
    required this.createdAt,
    required this.categories,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    final cats = (json['categories'] as List?) ?? const [];
    return ProductModel(
      id: json['id'] as int,
      name: (json['name'] ?? '') as String,
      description: (json['description'] ?? '') as String,
      image: (json['image'] ?? '') as String,
      inStock: (json['in_stock'] ?? 0) as int,
      isVisible: (json['is_visible'] ?? 0) as int,
      visibleTuesday: (json['visible_tuesday'] ?? 0) as int,
      price: int.tryParse((json['price']).toString()) ?? 0,
      // handle null, int, double, or string gracefully
      salePrice: (json['sale_price'] == null)
          ? null
          : double.tryParse(json['sale_price'].toString()),
      createdAt: (json['created_at'] ?? '') as String,
      categories: cats
          .cast<Map<String, dynamic>>()
          .map(CategoryModel.fromJson)
          .toList(),
    );
  }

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
      categories: categories.map((e) => e.toEntity()).toList(),
    );
  }
}

class CategoryWithProductsModel {
  final int categoryId;
  final String categoryName;
  final int categoryVisible;
  final List<ProductModel> products;

  CategoryWithProductsModel({
    required this.categoryId,
    required this.categoryName,
    required this.categoryVisible,
    required this.products,
  });

  factory CategoryWithProductsModel.fromJson(Map<String, dynamic> json) {
    final items = (json['products'] as List?) ?? const [];
    return CategoryWithProductsModel(
      categoryId: json['category_id'] as int,
      categoryName: (json['category_name'] ?? '') as String,
      categoryVisible: (json['category_visible'] ?? 0) as int,
      products: items
          .cast<Map<String, dynamic>>()
          .map(ProductModel.fromJson)
          .toList(),
    );
  }

  CategoryWithProductsEntity toEntity() {
    return CategoryWithProductsEntity(
      categoryId: categoryId,
      categoryName: categoryName,
      categoryVisible: categoryVisible,
      products: products.map((e) => e.toEntity()).toList(),
    );
  }
}
