import 'package:freshBakes/features/my_orders/domain/entities/orders_entity.dart';

class OrderModel extends OrderEntity {
  OrderModel({
    required int id,
    required ClientEntity client,
    DeliveryModel? delivery,  // Delivery is now nullable
    required AddressEntity address,
    required String status,
    required List<ProductEntity> products,
    required double subtotal,
    required double shipping,
    required double total,
    required String createdAt,
    required String time,
  }) : super(
    id: id,
    client: client,
    address: address,
    status: status,
    products: products,
    subtotal: subtotal,
    shipping: shipping,
    delivery: delivery,  // Delivery is nullable in the parent class as well
    total: total,
    createdAt: createdAt,
    time: time,
  );

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'],
      client: ClientModel.fromJson(json['client']),
      delivery: json['delivery'] != null ? DeliveryModel.fromJson(json['delivery']) : null,
      address: AddressModel.fromJson(json['address']),
      status: json['status'],
      products: (json['products'] as List)
          .map((productJson) => ProductModel.fromJson(productJson))
          .toList(),
      subtotal: json['subtotal'].toDouble(),
      shipping: json['shipping'].toDouble(),
      total: json['total'].toDouble(),
      createdAt: json['created_at'],
      time: json['time'],
    );
  }
}
class PaginationModel extends PaginationEntity {
  PaginationModel({
    required int currentPage,
    required int totalPages,
    int? nextPage,
  }) : super(currentPage: currentPage, totalPages: totalPages, nextPage: nextPage);

  factory PaginationModel.fromJson(Map<String, dynamic> json) {
    return PaginationModel(
      currentPage: int.tryParse(json['current_page'].toString()) ?? 0,
      totalPages: int.tryParse(json['total_pages'].toString()) ?? 0,
      nextPage: json['next_page'] != null
          ? int.tryParse(json['next_page'].toString())
          : null,
    );
  }
}
class OrdersWithPaginationModel extends OrdersWithPaginationEntity {
  OrdersWithPaginationModel({
    required List<OrderEntity> orders,
    required PaginationEntity pagination,
  }) : super(orders: orders, pagination: pagination);

  factory OrdersWithPaginationModel.fromJson(Map<String, dynamic> json) {
    return OrdersWithPaginationModel(
      orders: (json['data']['orders'] as List)
          .map((orderJson) => OrderModel.fromJson(orderJson))
          .toList(),
      pagination: PaginationModel.fromJson(json['data']['pagination']),
    );
  }
}
class ClientModel extends ClientEntity {
  ClientModel({
    required int id,
    required String name,
    required String email,
    required String phone,
  }) : super(
    id: id,
    name: name,
    email: email,
    phone: phone,
  );

  factory ClientModel.fromJson(Map<String, dynamic> json) {
    return ClientModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
    );
  }
}class DeliveryModel extends DeliveryEntity {
  DeliveryModel({
    required int id,
    required BranchEntity branch,
    required DeliveryUserEntity user,
  }) : super(
    id: id,
    branch: branch,
    user: user,
  );

  factory DeliveryModel.fromJson(Map<String, dynamic> json) {
    return DeliveryModel(
      id: json['id'],
      branch: BranchModel.fromJson(json['branch']),
      user: DeliveryUserModel.fromJson(json['user']),
    );
  }
}

class DeliveryUserModel extends DeliveryUserEntity {
  DeliveryUserModel({
    required int id,
    required String name,
    required String email,
    required String phone,
  }) : super(
    id: id,
    name: name,
    email: email,
    phone: phone,
  );

  factory DeliveryUserModel.fromJson(Map<String, dynamic> json) {
    return DeliveryUserModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
    );
  }
}

class AddressModel extends AddressEntity {
  AddressModel({
    required int id,
    required String fullAddress,
    required StreetEntity street,
    required String buildingNumber,
    required String floor,
    required String apartmentNumber,
    required double lat,
    required double long,
  }) : super(
    id: id,
    fullAddress: fullAddress,
    street: street,
    buildingNumber: buildingNumber,
    floor: floor,
    apartmentNumber: apartmentNumber,
    lat: lat,
    long: long,
  );

  factory AddressModel.fromJson(Map<String, dynamic> json) {
    return AddressModel(
      id: json['id'],
      fullAddress: json['full_address'],
      street: StreetModel.fromJson(json['street']),
      buildingNumber: json['building_number'],
      floor: json['floor'],
      apartmentNumber: json['apartment_number'],
      lat: double.tryParse(json['lat'].toString()) ?? 0.0,
      long: double.tryParse(json['long'].toString()) ?? 0.0,
    );
  }
}
class ProductModel extends ProductEntity {
  ProductModel({
    required int id,
    required String name,
    required String image,
    required int quantity,
    required double price,
    required double total,
  }) : super(
    id: id,
    name: name,
    image: image,
    quantity: quantity,
    price: price,
    total: total,
  );

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      name: json['name'],
      image: json['image'],
      quantity: json['quantity'],
      price: json['price'].toDouble(),
      total: json['total'].toDouble(),
    );
  }
}
class StreetModel extends StreetEntity {
  StreetModel({
    required int id,
    required String name,
    required double rate,
    required AreaEntity area,
    required BranchEntity branch,
  }) : super(
    id: id,
    name: name,
    rate: rate,
    area: area,
    branch: branch,
  );

  factory StreetModel.fromJson(Map<String, dynamic> json) {
    return StreetModel(
      id: json['id'],
      name: json['name'],
      rate: json['rate'].toDouble(),
      area: AreaModel.fromJson(json['area']),
      branch: BranchModel.fromJson(json['branch']),
    );
  }
}
class AreaModel extends AreaEntity {
  AreaModel({
    required int id,
    required String name,
    required CityEntity city,
  }) : super(
    id: id,
    name: name,
    city: city,
  );

  factory AreaModel.fromJson(Map<String, dynamic> json) {
    return AreaModel(
      id: json['id'],
      name: json['name'],
      city: CityModel.fromJson(json['city']),
    );
  }
}
class CityModel extends CityEntity {
  CityModel({
    required int id,
    required String name,
  }) : super(
    id: id,
    name: name,
  );

  factory CityModel.fromJson(Map<String, dynamic> json) {
    return CityModel(
      id: json['id'],
      name: json['name'],
    );
  }
}
class BranchModel extends BranchEntity {
  BranchModel({
    required int id,
    required String name,
  }) : super(
    id: id,
    name: name,
  );

  factory BranchModel.fromJson(Map<String, dynamic> json) {
    return BranchModel(
      id: json['id'],
      name: json['name'],
    );
  }
}
