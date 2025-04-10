import 'package:freshBakes/features/cart/data/models/order_model.dart';

class OrderEntity {
  final int id;
  final ClientEntity client;
  final AddressEntity address;
  final String status;
  final List<OrderedProductEntity> products;
  final double subtotal;
  final double shipping;
  final double total;
  final String createdAt;
  final String time;

  OrderEntity({
    required this.id,
    required this.client,
    required this.address,
    required this.status,
    required this.products,
    required this.subtotal,
    required this.shipping,
    required this.total,
    required this.createdAt,
    required this.time,
  });
}

class ClientEntity {
  final int id;
  final String name;
  final String email;
  final String phone;

  ClientEntity({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
  });
}

class AddressEntity {
  final int id;
  final String fullAddress;
  final StreetEntity street;
  final String buildingNumber;
  final String floor;
  final String apartmentNumber;
  final String lat;
  final String long;
  final int isDefault;

  AddressEntity({
    required this.id,
    required this.fullAddress,
    required this.street,
    required this.buildingNumber,
    required this.floor,
    required this.apartmentNumber,
    required this.lat,
    required this.long,
    required this.isDefault,
  });
}

class StreetEntity {
  final int id;
  final String name;
  final double rate;
  final AreaEntity area;
  final BranchEntity branch;

  StreetEntity({
    required this.id,
    required this.name,
    required this.rate,
    required this.area,
    required this.branch,
  });
}

class AreaEntity {
  final int id;
  final String name;
  final CityEntity city;

  AreaEntity({
    required this.id,
    required this.name,
    required this.city,
  });
}

class CityEntity {
  final int id;
  final String name;

  CityEntity({
    required this.id,
    required this.name,
  });
}

class BranchEntity {
  final int id;
  final String name;

  BranchEntity({
    required this.id,
    required this.name,
  });
}

class OrderedProductEntity {
  final int id;
  final String name;
  final String image;
  final int quantity;
  final double price;
  final double total;

  OrderedProductEntity({
    required this.id,
    required this.name,
    required this.image,
    required this.quantity,
    required this.price,
    required this.total,
  });
}
// order_model_mapper.dart

// OrderModel → OrderEntity
extension OrderModelMapper on OrderModel {
  OrderEntity toEntity() {
    return OrderEntity(
      id: id,
      client: (client as ClientModel).toEntity(),
      address: (address as AddressModel).toEntity(),
      status: status,
      products: products.map((e) => (e as OrderedProductModel).toEntity()).toList(),
      subtotal: subtotal,
      shipping: shipping,
      total: total,
      createdAt: createdAt,
      time: time,
    );
  }
}

// ClientModel → ClientEntity
extension ClientModelMapper on ClientModel {
  ClientEntity toEntity() {
    return ClientEntity(
      id: id,
      name: name,
      email: email,
      phone: phone,
    );
  }
}

// AddressModel → AddressEntity
extension AddressModelMapper on AddressModel {
  AddressEntity toEntity() {
    return AddressEntity(
      id: id,
      fullAddress: fullAddress,
      street: (street as StreetModel).toEntity(),
      buildingNumber: buildingNumber,
      floor: floor,
      apartmentNumber: apartmentNumber,
      lat: lat,
      long: long,
      isDefault: isDefault,
    );
  }
}

// StreetModel → StreetEntity
extension StreetModelMapper on StreetModel {
  StreetEntity toEntity() {
    return StreetEntity(
      id: id,
      name: name,
      rate: rate,
      area: (area as AreaModel).toEntity(),
      branch: (branch as BranchModel).toEntity(),
    );
  }
}

// AreaModel → AreaEntity
extension AreaModelMapper on AreaModel {
  AreaEntity toEntity() {
    return AreaEntity(
      id: id,
      name: name,
      city: (city as CityModel).toEntity(),
    );
  }
}

// CityModel → CityEntity
extension CityModelMapper on CityModel {
  CityEntity toEntity() {
    return CityEntity(
      id: id,
      name: name,
    );
  }
}

// BranchModel → BranchEntity
extension BranchModelMapper on BranchModel {
  BranchEntity toEntity() {
    return BranchEntity(
      id: id,
      name: name,
    );
  }
}

// OrderedProductModel → OrderedProductEntity
extension OrderedProductModelMapper on OrderedProductModel {
  OrderedProductEntity toEntity() {
    return OrderedProductEntity(
      id: id,
      name: name,
      image: image,
      quantity: quantity,
      price: price,
      total: total,
    );
  }
}
