import 'package:freshBakes/features/addresses/domain/entities/add_address_entity.dart';

class AddAddressModel extends AddAddressEntity {
  AddAddressModel({
    required int id,
    required String fullAddress,
    required String buildingNumber,
    required String floor,
    required String apartmentNumber,
    required double lat,
    required double long,
    required bool isDefault,
    required StreetModel street,
  }) : super(
    id: id,
    fullAddress: fullAddress,
    buildingNumber: buildingNumber,
    floor: floor,
    apartmentNumber: apartmentNumber,
    lat: lat,
    long: long,
    isDefault: isDefault,
    street: street,
  );

  factory AddAddressModel.fromJson(Map<String, dynamic> json) {
    return AddAddressModel(
      id: json['address']['id'],
      fullAddress: json['address']['full_address'],
      buildingNumber: json['address']['building_number'],
      floor: json['address']['floor'],
      apartmentNumber: json['address']['apartment_number'],
      lat: double.parse(json['address']['lat']),
      long: double.parse(json['address']['long']),
      isDefault: json['address']['is_default'] == 1,
      street: StreetModel.fromJson(json['address']['street']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'address': {
        'id': id,
        'full_address': fullAddress,
        'building_number': buildingNumber,
        'floor': floor,
        'apartment_number': apartmentNumber,
        'lat': lat,
        'long': long,
        'is_default': isDefault ? 1 : 0,
        'street': street.toJson(),
      },
    };
  }

  // Convert AddAddressModel to AddAddressEntity
  @override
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
      rate: double.parse(json['rate'].toString()),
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

  // Convert StreetModel to StreetEntity
  @override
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

class AreaModel extends AreaEntity {
  AreaModel({
    required int id,
    required String name,
    required CityEntity city,
  }) : super(id: id, name: name, city: city);

  factory AreaModel.fromJson(Map<String, dynamic> json) {
    return AreaModel(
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

  // Convert AreaModel to AreaEntity
  @override
  AreaEntity toEntity() {
    return AreaEntity(
      id: id,
      name: name,
      city: city.toEntity(),
    );
  }
}

class CityModel extends CityEntity {
  CityModel({
    required int id,
    required String name,
  }) : super(id: id, name: name);

  factory CityModel.fromJson(Map<String, dynamic> json) {
    return CityModel(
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

  // Convert CityModel to CityEntity
  @override
  CityEntity toEntity() {
    return CityEntity(
      id: id,
      name: name,
    );
  }
}

class BranchModel extends BranchEntity {
  BranchModel({
    required int id,
    required String name,
  }) : super(id: id, name: name);

  factory BranchModel.fromJson(Map<String, dynamic> json) {
    return BranchModel(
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

  // Convert BranchModel to BranchEntity
  @override
  BranchEntity toEntity() {
    return BranchEntity(
      id: id,
      name: name,
    );
  }
}
