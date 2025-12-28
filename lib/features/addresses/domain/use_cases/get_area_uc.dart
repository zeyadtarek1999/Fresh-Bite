import 'dart:developer';

import 'package:FreshBite/features/addresses/domain/entities/area_entity.dart';
import 'package:FreshBite/features/addresses/domain/repositories/address_repository.dart';

class GetAreasUseCase {
  final AddressRepository repository;

  GetAreasUseCase({required this.repository});

   Future<List<AreaAddressEntity>> execute(String cityId) async {
    try {
      return await repository.getAreas(cityId);
    } catch (e, stackTrace) {
      log('[GetAreasUseCase] Error: $e\n$stackTrace');
      rethrow;
    }
  }
}
