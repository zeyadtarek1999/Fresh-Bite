// lib/features/home/data/models/category_model.dart
import 'dart:convert';

class CategoryModelProduct  {
  final int id;
  final String name;
  final String image;   // may be empty
  final String icon;    // may be empty
  final int isVisible;  // 0/1

  const CategoryModelProduct ({
    required this.id,
    required this.name,
    required this.image,
    required this.icon,
    required this.isVisible,
  });

  factory CategoryModelProduct .fromJson(Map<String, dynamic> json) {
    return CategoryModelProduct (
      id: json['id'] as int,
      name: (json['name'] ?? '') as String,
      image: (json['image'] ?? '') as String,
      icon: (json['icon'] ?? '') as String,
      isVisible: (json['is_visible'] ?? 0) as int,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'image': image,
    'icon': icon,
    'is_visible': isVisible,
  };

  CategoryModelProduct copyWith({
    int? id,
    String? name,
    String? image,
    String? icon,
    int? isVisible,
  }) {
    return CategoryModelProduct(
      id: id ?? this.id,
      name: name ?? this.name,
      image: image ?? this.image,
      icon: icon ?? this.icon,
      isVisible: isVisible ?? this.isVisible,
    );
  }

  // Optional helpers if working with raw strings.
  static List<CategoryModelProduct> listFromJson(List<dynamic> data) {
    return data
        .cast<Map<String, dynamic>>()
        .map(CategoryModelProduct.fromJson)
        .toList();
  }

  static List<CategoryModelProduct> listFromJsonString(String jsonStr) {
    final map = json.decode(jsonStr) as Map<String, dynamic>;
    final data = (map['data'] as List?) ?? const [];
    return listFromJson(data);
  }

  @override
  bool operator ==(Object other) {
    return other is CategoryModelProduct &&
        other.id == id &&
        other.name == name &&
        other.image == image &&
        other.icon == icon &&
        other.isVisible == isVisible;
  }

  @override
  int get hashCode =>
      id.hashCode ^
      name.hashCode ^
      image.hashCode ^
      icon.hashCode ^
      isVisible.hashCode;

  @override
  String toString() =>
      'CategoryModelProduct(id: $id, name: $name, image: $image, icon: $icon, isVisible: $isVisible)';
}
class CategoriesResponse {
  final String status;
  final String msg;
  final List<CategoryModelProduct> data;

  const CategoriesResponse({
    required this.status,
    required this.msg,
    required this.data,
  });

  factory CategoriesResponse.fromJson(Map<String, dynamic> json) {
    final list = (json['data'] as List?) ?? const [];
    return CategoriesResponse(
      status: (json['status'] ?? '') as String,
      msg: (json['msg'] ?? '') as String,
      data: CategoryModelProduct.listFromJson(list),
    );
  }
}