import 'package:freshBakes/features/addresses/domain/entities/city_entity.dart';

class CityAddressModel extends CityAddressEntity {
  CityAddressModel({
    required int id,
    required String name,
  }) : super(id: id, name: name);

  factory CityAddressModel.fromJson(Map<String, dynamic> json) {
    return CityAddressModel(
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

  // Add the toEntity() method to convert the model to the entity
  CityAddressEntity toEntity() {
    return CityAddressEntity(
      id: id,
      name: name,
    );
  }
}
