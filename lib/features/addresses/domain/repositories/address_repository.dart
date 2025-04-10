import 'package:freshBakes/features/addresses/domain/entities/add_address_entity.dart';
import 'package:freshBakes/features/addresses/domain/entities/area_entity.dart';
import 'package:freshBakes/features/addresses/domain/entities/streat_address_entity.dart';
import 'package:freshBakes/features/addresses/domain/entities/user_address_entity.dart';

import 'package:freshBakes/features/addresses/domain/entities/city_entity.dart';

abstract class AddressRepository {
  Future<List<UserAddressEntity>> getUserAddresses();
  Future<List<CityAddressEntity>> getCities();
  Future<List<AreaAddressEntity>> getAreas(String cityId);
  Future<List<StreetAddressEntity>> getStreets(String areaId);
  Future<AddAddressEntity> addAddress({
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
  });
  Future<void> updateAddress({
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
  });
  Future<void> deleteAddress({
    required int addressId,
  });
}
