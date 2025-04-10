
import 'package:freshBakes/features/addresses/domain/entities/streat_address_entity.dart';

class StreetAddressModel extends StreetAddressEntity {
  StreetAddressModel({
    required int id,
    required String name,
    required double rate,
    required AreaModel area,
    required BranchModel branch,
  }) : super(
    id: id,
    name: name,
    rate: rate,
    area: area,
    branch: branch,
  );

  factory StreetAddressModel.fromJson(Map<String, dynamic> json) {
    return StreetAddressModel(
      id: json['id'],
      name: json['name'],
      rate: double.parse(json['rate'].toString()), // Ensure rate is parsed as double
      area: AreaModel.fromJson(json['area']),
      branch: BranchModel.fromJson(json['branch']),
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

  // Convert StreetAddressModel to StreetAddressEntity
  @override
  StreetAddressEntity toEntity() {
    return StreetAddressEntity(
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
