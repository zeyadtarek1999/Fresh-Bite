import 'package:freshBakes/features/addresses/domain/entities/user_address_entity.dart';
class UserAddressModel extends UserAddressEntity {
  UserAddressModel({
    super.id,
    super.fullAddress,
    super.buildingNumber,
    super.floor,
    super.apartmentNumber,
    super.lat,
    super.long,
    super.isDefault,
    super.street,
  });

  factory UserAddressModel.fromJson(Map<String, dynamic> json) {
    return UserAddressModel(
      id: json['id'],
      fullAddress: json['full_address'],
      buildingNumber: json['building_number'],
      floor: json['floor'],
      apartmentNumber: json['apartment_number'],
      lat: _parseLatLong(json['lat']), // Safe parsing for lat
      long: _parseLatLong(json['long']), // Safe parsing for long
      isDefault: json['is_default'] ?? 0, // Default to 0 if null
      street: json['street'] != null ? StreetModel.fromJson(json['street']) : null, // Nullable street
    );
  }

  UserAddressEntity toEntity() {
    return UserAddressEntity(
      id: id,
      fullAddress: fullAddress,
      buildingNumber: buildingNumber,
      floor: floor,
      apartmentNumber: apartmentNumber,
      lat: lat,
      long: long,
      isDefault: isDefault,
      street: street, // No need to call toEntity on street
    );
  }

  // Method to safely parse lat/long to double
  static double? _parseLatLong(dynamic value) {
    // If the value is null or an empty string, return null
    if (value == null || value == '') {
      return null;
    }

    // Try to parse the value to a double and return it, or return null if parsing fails
    return double.tryParse(value.toString());
  }
}

class StreetModel extends StreetEntity {
  StreetModel({
    super.id,
    super.name,
    super.rate,
    super.area,
    super.branch,
  });

  factory StreetModel.fromJson(Map<String, dynamic> json) {
    return StreetModel(
      id: json['id'],
      name: json['name'],
      rate: (json['rate'] as num?)?.toDouble() ?? 0.0, // Make rate nullable
      area: json['area'] != null ? AreaModel.fromJson(json['area']) : null, // Nullable area
      branch: json['branch'] != null ? BranchModel.fromJson(json['branch']) : null, // Nullable branch
    );
  }
}

class AreaModel extends AreaEntity {
  AreaModel({
    super.id,
    super.name,
    super.city,
  });

  factory AreaModel.fromJson(Map<String, dynamic> json) {
    return AreaModel(
      id: json['id'],
      name: json['name'],
      city: json['city'] != null ? CityModel.fromJson(json['city']) : null, // Nullable city
    );
  }
}

class CityModel extends CityEntity {
  CityModel({
    super.id,
    super.name,
  });

  factory CityModel.fromJson(Map<String, dynamic> json) {
    return CityModel(
      id: json['id'],
      name: json['name'],
    );
  }

  CityEntity toEntity() {
    return CityEntity(
      id: id,
      name: name,
    );
  }
}

class BranchModel extends BranchEntity {
  BranchModel({
    super.id,
    super.name,
  });

  factory BranchModel.fromJson(Map<String, dynamic> json) {
    return BranchModel(
      id: json['id'],
      name: json['name'],
    );
  }

  BranchEntity toEntity() {
    return BranchEntity(
      id: id,
      name: name,
    );
  }
}
