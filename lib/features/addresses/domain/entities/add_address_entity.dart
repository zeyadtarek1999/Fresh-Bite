class AddAddressEntity {
  final int id;
  final String fullAddress;
  final String buildingNumber;
  final String floor;
  final String apartmentNumber;
  final double lat;
  final double long;
  final bool isDefault;
  final StreetEntity street;

  AddAddressEntity({
    required this.id,
    required this.fullAddress,
    required this.buildingNumber,
    required this.floor,
    required this.apartmentNumber,
    required this.lat,
    required this.long,
    required this.isDefault,
    required this.street,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'full_address': fullAddress,
      'building_number': buildingNumber,
      'floor': floor,
      'apartment_number': apartmentNumber,
      'lat': lat,
      'long': long,
      'is_default': isDefault ? 1 : 0,
      'street': street.toJson(),
    };
  }

  // Convert AddAddressEntity to AddAddressModel
  AddAddressEntity toEntity() {
    return AddAddressEntity(
      id: id,
      fullAddress: fullAddress,
      buildingNumber: buildingNumber,
      floor: floor,
      apartmentNumber: apartmentNumber,
      lat: lat,
      long: long,
      isDefault: isDefault,
      street: street.toEntity(),
    );
  }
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

  factory StreetEntity.fromJson(Map<String, dynamic> json) {
    return StreetEntity(
      id: json['id'],
      name: json['name'],
      rate: json['rate'] != null ? double.parse(json['rate'].toString()) : 0.0,
      area: AreaEntity.fromJson(json['area']),
      branch: BranchEntity.fromJson(json['branch']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'rate': rate,
      'area': area.toJson(),
      'branch': branch.toJson(),
    };
  }

  // Convert StreetEntity to StreetModel
  StreetEntity toEntity() {
    return StreetEntity(
      id: id,
      name: name,
      rate: rate,
      area: area.toEntity(),
      branch: branch.toEntity(),
    );
  }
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

  factory AreaEntity.fromJson(Map<String, dynamic> json) {
    return AreaEntity(
      id: json['id'],
      name: json['name'],
      city: CityEntity.fromJson(json['city']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'city': city.toJson(),
    };
  }

  // Convert AreaEntity to AreaModel
  AreaEntity toEntity() {
    return AreaEntity(
      id: id,
      name: name,
      city: city.toEntity(),
    );
  }
}

class CityEntity {
  final int id;
  final String name;

  CityEntity({
    required this.id,
    required this.name,
  });

  factory CityEntity.fromJson(Map<String, dynamic> json) {
    return CityEntity(
      id: json['id'],
      name: json['name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
    };
  }

  // Convert CityEntity to CityModel
  CityEntity toEntity() {
    return CityEntity(
      id: id,
      name: name,
    );
  }
}

class BranchEntity {
  final int id;
  final String name;

  BranchEntity({
    required this.id,
    required this.name,
  });

  factory BranchEntity.fromJson(Map<String, dynamic> json) {
    return BranchEntity(
      id: json['id'],
      name: json['name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
    };
  }

  // Convert BranchEntity to BranchModel
  BranchEntity toEntity() {
    return BranchEntity(
      id: id,
      name: name,
    );
  }
}
