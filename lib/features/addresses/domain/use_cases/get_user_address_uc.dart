import 'package:freshBakes/features/addresses/domain/entities/user_address_entity.dart';
import 'package:freshBakes/features/addresses/domain/repositories/address_repository.dart';

class GetUserAddressesUseCase {
  final AddressRepository repository;

  GetUserAddressesUseCase(this.repository);

  Future<List<UserAddressEntity>> execute() {
    return repository.getUserAddresses();
  }
}
