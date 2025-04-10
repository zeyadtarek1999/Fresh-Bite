import 'package:freshBakes/features/home/domain/entities/products_entity.dart';


class CategoryModel extends CategoryEntity {
  CategoryModel({
    required super.id,
    required super.name,
    required super.isVisible,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'],
      name: json['name'],
      isVisible: json['is_visible'],
    );
  }

  CategoryEntity toEntity() {
    return CategoryEntity(id: id, name: name, isVisible: isVisible);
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
  final int price;
  final double? salePrice;
  final String createdAt;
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
    this.salePrice,
    required this.createdAt,
    required this.categories,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      name: json['name'],
      description: json['description'] ?? '',
      image: json['image'] ?? '',
      inStock: json['in_stock'],
      isVisible: json['is_visible'],
      visibleTuesday: json['visible_tuesday'],
      price: json['price'],
      salePrice: json['sale_price'] != null ? double.tryParse(json['sale_price'].toString()) : null,
      createdAt: json['created_at'],
      categories: (json['categories'] as List<dynamic>)
          .map((cat) => CategoryModel.fromJson(cat))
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
    return CategoryWithProductsModel(
      categoryId: json['category_id'],
      categoryName: json['category_name'],
      categoryVisible: json['category_visible'],
      products: (json['products'] as List<dynamic>)
          .map((product) => ProductModel.fromJson(product))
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
