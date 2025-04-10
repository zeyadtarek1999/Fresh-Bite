import 'dart:developer';

import 'package:freshBakes/features/addresses/domain/entities/streat_address_entity.dart';
import 'package:freshBakes/features/addresses/domain/repositories/address_repository.dart';

class GetStreetsUseCase {
  final AddressRepository repository;

  GetStreetsUseCase({required this.repository});

   Future<List<StreetAddressEntity>> execute(String areaId) async {
    try {
      return await repository.getStreets(areaId);
    } catch (e, stackTrace) {
      log('[GetStreetsUseCase] Error: $e\n$stackTrace');
      rethrow;
    }
  }
}
