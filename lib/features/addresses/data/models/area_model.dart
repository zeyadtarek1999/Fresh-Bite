import 'package:freshBakes/features/addresses/domain/entities/area_entity.dart';

class AreaAddressModel extends AreaAddressEntity {
  AreaAddressModel({
    required int id,
    required String name,
    required CityModel city,
  }) : super(id: id, name: name, city: city);

  factory AreaAddressModel.fromJson(Map<String, dynamic> json) {
    return AreaAddressModel(
      id: json['id'],
      name: json['name'],
      city: CityModel.fromJson(json['city']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'city': city.toJson(),
    };
  }

  // Convert model to entity
  @override
  AreaAddressEntity toEntity() {
    return AreaAddressEntity(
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

  // Convert model to entity
  @override
  CityEntity toEntity() {
    return CityEntity(
      id: id,
      name: name,
    );
  }
}
