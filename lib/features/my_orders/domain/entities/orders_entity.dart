class OrderEntity {
  final int id;
  final ClientEntity client;
  final DeliveryEntity? delivery;
  final AddressEntity address;
  final String status;
  final List<ProductEntity> products;
  final double subtotal;
  final double shipping;
  final double total;
  final String createdAt;
  final String time;
  final String? shippedAt;
  final String? completedAt;

  OrderEntity({
    required this.id,
    required this.client,
    this.delivery,
    required this.address,
    required this.status,
    required this.products,
    required this.subtotal,
    required this.shipping,
    required this.total,
    required this.createdAt,
    required this.time,
    this.shippedAt,
    this.completedAt,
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

class DeliveryEntity {
  final int? id;
  final BranchEntity? branch;
  final DeliveryUserEntity? user;

  DeliveryEntity({
    this.id,
    this.branch,
    this.user,
  });
}

class DeliveryUserEntity {
  final int id;
  final String name;
  final String email;
  final String phone;

  DeliveryUserEntity({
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
  final double lat;
  final double long;
  final int? isDefault;

  AddressEntity({
    required this.id,
    required this.fullAddress,
    required this.street,
    required this.buildingNumber,
    required this.floor,
    required this.apartmentNumber,
    required this.lat,
    required this.long,
    this.isDefault,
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

class ProductEntity {
  final int id;
  final String name;
  final String image;
  final int quantity;
  final double price;
  final double total;

  ProductEntity({
    required this.id,
    required this.name,
    required this.image,
    required this.quantity,
    required this.price,
    required this.total,
  });
}

class PaginationEntity {
  final int currentPage;
  final int totalPages;
  final int? nextPage;

  PaginationEntity({
    required this.currentPage,
    required this.totalPages,
    this.nextPage,
  });
}

class OrdersWithPaginationEntity {
  final List<OrderEntity> orders;
  final PaginationEntity pagination;

  OrdersWithPaginationEntity({
    required this.orders,
    required this.pagination,
  });
}
