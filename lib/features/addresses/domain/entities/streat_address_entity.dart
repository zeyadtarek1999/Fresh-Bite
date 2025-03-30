class StreetAddressEntity {
  final int id;
  final String name;
  final double rate;
  final AreaEntity area;
  final BranchEntity branch;

  StreetAddressEntity({
    required this.id,
    required this.name,
    required this.rate,
    required this.area,
    required this.branch,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'rate': rate,
      'area': area.toJson(),
      'branch': branch.toJson(),
    };
  }

  // Convert StreetAddressEntity to Entity (not necessary if the entity already exists)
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

class AreaEntity {
  final int id;
  final String name;
  final CityEntity city;

  AreaEntity({
    required this.id,
    required this.name,
    required this.city,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'city': city.toJson(),
    };
  }

  // Convert AreaEntity to its Entity type
  AreaEntity toEntity() {
    return AreaEntity(
      id: id,
      name: name,
      city: city.toEntity(),
    );
  }

  factory AreaEntity.fromJson(Map<String, dynamic> json) {
    return AreaEntity(
      id: json['id'],
      name: json['name'],
      city: CityEntity.fromJson(json['city']),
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

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
    };
  }

  // Convert CityEntity to its Entity type
  CityEntity toEntity() {
    return CityEntity(
      id: id,
      name: name,
    );
  }

  factory CityEntity.fromJson(Map<String, dynamic> json) {
    return CityEntity(
      id: json['id'],
      name: json['name'],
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

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
    };
  }

  // Convert BranchEntity to its Entity type
  BranchEntity toEntity() {
    return BranchEntity(
      id: id,
      name: name,
    );
  }

  factory BranchEntity.fromJson(Map<String, dynamic> json) {
    return BranchEntity(
      id: json['id'],
      name: json['name'],
    );
  }
}
