import 'dart:developer';

import 'package:freshBakes/features/addresses/domain/entities/add_address_entity.dart';
import 'package:freshBakes/features/addresses/domain/repositories/address_repository.dart';

class AddAddressUseCase {
  final AddressRepository repository;

  AddAddressUseCase({required this.repository});

  Future<AddAddressEntity> execute({
    required int cityId,
    required int areaId,
    required int streetId,
    required String fullAddress,
    required String buildingNumber,
    required String floor,
    required String apartmentNumber,
    required double lat,
    required double long,
    required bool isDefault,
  }) async {
    try {
      return await repository.addAddress(
        cityId: cityId,
        areaId: areaId,
        streetId: streetId,
        fullAddress: fullAddress,
        buildingNumber: buildingNumber,
        floor: floor,
        apartmentNumber: apartmentNumber,
        lat: lat,
        long: long,
        isDefault: isDefault,
      );
    } catch (e, stackTrace) {
      log('[AddAddressUseCase] Error: $e\n$stackTrace');
      rethrow;
    }
  }
}
