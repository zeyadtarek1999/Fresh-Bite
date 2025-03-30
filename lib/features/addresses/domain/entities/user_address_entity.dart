class UserAddressEntity {
  final  int?id;
  final String? fullAddress; // Nullable
  final String? buildingNumber; // Nullable
  final String? floor; // Nullable
  final String? apartmentNumber; // Nullable
  final double? lat; // Nullable
  final double? long; // Nullable
  final int? isDefault; // Nullable
  final StreetEntity? street; // Nullable

  UserAddressEntity({
      this.id,
    this.fullAddress,
    this.buildingNumber,
    this.floor,
    this.apartmentNumber,
    this.lat,
    this.long,
    this.isDefault,
    this.street,
  });

  // Add copyWith method
  UserAddressEntity copyWith({
    int? id,
    String? fullAddress,
    String? buildingNumber,
    String? floor,
    String? apartmentNumber,
    String? lat,
    String? long,
    int? isDefault,
    StreetEntity? street,
  }) {
    return UserAddressEntity(
      id: id ?? this.id,
      fullAddress: fullAddress ?? this.fullAddress,
      buildingNumber: buildingNumber ?? this.buildingNumber,
      floor: floor ?? this.floor,
      apartmentNumber: apartmentNumber ?? this.apartmentNumber,
      lat: _parseLatLong(lat) ?? this.lat,
      long: _parseLatLong(long) ?? this.long,

      isDefault: isDefault ?? this.isDefault,
      street: street ?? this.street,
    );
  }
}
double? _parseLatLong(dynamic value) {
  // Check if the value is already a double
  if (value is double) {
    return value;
  }

  // Check if the value is a string and try to parse it
  if (value is String) {
    return double.tryParse(value) ?? 0.0; // Default to 0.0 if parsing fails
  }

  // If it's neither a double nor a valid string, return null
  return null;
}

class StreetEntity {
  final  int?id;
  final String? name; // Nullable
  final double? rate; // Nullable
  final AreaEntity? area; // Nullable
  final BranchEntity? branch; // Nullable

  StreetEntity({
      this.id,
    this.name,
    this.rate,
    this.area,
    this.branch,
  });
}

class AreaEntity {
  final  int?id;
  final String? name; // Nullable
  final CityEntity? city; // Nullable

  AreaEntity({
      this.id,
    this.name,
    this.city,
  });
}

class CityEntity {
  final  int?id;
  final String? name; // Nullable

  CityEntity({
      this.id,
    this.name,
  });
}

class BranchEntity {
  final  int?id;
  final String? name; // Nullable

  BranchEntity({
      this.id,
    this.name,
  });
}
