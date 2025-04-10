import 'package:freshBakes/features/addresses/domain/repositories/address_repository.dart';

class DeleteAddressUseCase {
  final AddressRepository addressRepository;

  DeleteAddressUseCase({required this.addressRepository});

  Future<void> execute({required int addressId}) async {
    try {
      await addressRepository.deleteAddress(addressId: addressId);
    } catch (e) {
      rethrow;
    }
  }
}
