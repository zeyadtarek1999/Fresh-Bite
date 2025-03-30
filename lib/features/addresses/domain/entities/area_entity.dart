class AreaAddressEntity {
  final int id;
  final String name;
  final CityEntity city;

  AreaAddressEntity({
    required this.id,
    required this.name,
    required this.city,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'city': city.toJson(), // City entity to JSON
    };
  }

  // This method returns itself as it is already an entity
  AreaAddressEntity toEntity() {
    return AreaAddressEntity(
      id: id,
      name: name,
      city: city.toEntity(), // Convert CityEntity to itself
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

  // This method returns itself as it is already an entity
  CityEntity toEntity() {
    return CityEntity(id: id, name: name);
  }
}

