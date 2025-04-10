import 'dart:developer';

import 'package:freshBakes/features/addresses/domain/entities/city_entity.dart';
import 'package:freshBakes/features/addresses/domain/repositories/address_repository.dart';

class GetCitiesUseCase {
  final AddressRepository repository;

  GetCitiesUseCase({required this.repository});

  Future<List<CityAddressEntity>> execute() async {
    try {
      return await repository.getCities();
    } catch (e, stackTrace) {
      log('[GetCitiesUseCase] Error: $e\n$stackTrace');
      rethrow;
    }
  }
}
