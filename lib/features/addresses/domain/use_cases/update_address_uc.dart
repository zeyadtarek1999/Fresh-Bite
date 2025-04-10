// update_address_use_case.dart

import 'package:freshBakes/features/addresses/domain/repositories/address_repository.dart';

class UpdateAddressUseCase {
  final AddressRepository addressRepository;

  UpdateAddressUseCase({required this.addressRepository});

  Future<void> execute({
    required int addressId,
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
      await addressRepository.updateAddress(
        addressId: addressId,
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
    } catch (e) {
      rethrow;
    }
  }
}
