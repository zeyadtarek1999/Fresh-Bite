import 'package:freshBakes/features/cart/domain/entities/order_entity.dart';


class OrderModel extends OrderEntity {
  OrderModel({
    required super.id,
    required super.client,
    required super.address,
    required super.status,
    required super.products,
    required super.subtotal,
    required super.shipping,
    required super.total,
    required super.createdAt,
    required super.time,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'],
      client: ClientModel.fromJson(json['client']),
      address: AddressModel.fromJson(json['address']),
      status: json['status'],
      products: (json['products'] as List)
          .map((item) => OrderedProductModel.fromJson(item))
          .toList(),
      subtotal: (json['subtotal'] as num).toDouble(),
      shipping: (json['shipping'] as num).toDouble(),
      total: (json['total'] as num).toDouble(),
      createdAt: json['created_at'],
      time: json['time'],
    );
  }
}

class ClientModel extends ClientEntity {
  ClientModel({
    required super.id,
    required super.name,
    required super.email,
    required super.phone,
  });

  factory ClientModel.fromJson(Map<String, dynamic> json) {
    return ClientModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
    );
  }
}

class AddressModel extends AddressEntity {
  AddressModel({
    required super.id,
    required super.fullAddress,
    required super.street,
    required super.buildingNumber,
    required super.floor,
    required super.apartmentNumber,
    required super.lat,
    required super.long,
    required super.isDefault,
  });

  factory AddressModel.fromJson(Map<String, dynamic> json) {
    return AddressModel(
      id: json['id'],
      fullAddress: json['full_address'],
      street: StreetModel.fromJson(json['street']),
      buildingNumber: json['building_number'],
      floor: json['floor'],
      apartmentNumber: json['apartment_number'],
      lat: json['lat'],
      long: json['long'],
      isDefault: json['is_default'],
    );
  }
}

class StreetModel extends StreetEntity {
  StreetModel({
    required super.id,
    required super.name,
    required super.rate,
    required super.area,
    required super.branch,
  });

  factory StreetModel.fromJson(Map<String, dynamic> json) {
    return StreetModel(
      id: json['id'],
      name: json['name'],
      rate: (json['rate'] as num).toDouble(),
      area: AreaModel.fromJson(json['area']),
      branch: BranchModel.fromJson(json['branch']),
    );
  }
}

class AreaModel extends AreaEntity {
  AreaModel({
    required super.id,
    required super.name,
    required super.city,
  });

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
    required super.id,
    required super.name,
  });

  factory CityModel.fromJson(Map<String, dynamic> json) {
    return CityModel(
      id: json['id'],
      name: json['name'],
    );
  }
}

class BranchModel extends BranchEntity {
  BranchModel({
    required super.id,
    required super.name,
  });

  factory BranchModel.fromJson(Map<String, dynamic> json) {
    return BranchModel(
      id: json['id'],
      name: json['name'],
    );
  }
}

class OrderedProductModel extends OrderedProductEntity {
  OrderedProductModel({
    required super.id,
    required super.name,
    required super.image,
    required super.quantity,
    required super.price,
    required super.total,
  });

  factory OrderedProductModel.fromJson(Map<String, dynamic> json) {
    return OrderedProductModel(
      id: json['id'],
      name: json['name'],
      image: json['image'],
      quantity: json['quantity'],
      price: (json['price'] as num).toDouble(),
      total: (json['total'] as num).toDouble(),
    );
  }
}
