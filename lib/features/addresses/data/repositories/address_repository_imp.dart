import 'dart:developer';
import 'package:freshBakes/features/addresses/data/data_sources/address_remote_data_source.dart';
import 'package:freshBakes/features/addresses/domain/entities/streat_address_entity.dart';
import 'package:freshBakes/features/addresses/domain/entities/user_address_entity.dart';
import 'package:freshBakes/features/addresses/domain/entities/city_entity.dart';
import 'package:freshBakes/features/addresses/domain/entities/area_entity.dart';
 import 'package:freshBakes/features/addresses/domain/entities/add_address_entity.dart';
import 'package:freshBakes/features/addresses/domain/repositories/address_repository.dart';

class AddressRepositoryImpl implements AddressRepository {
  final AddressRemoteDataSource remoteDataSource;

  AddressRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<UserAddressEntity>> getUserAddresses() async {
    try {
      final models = await remoteDataSource.getUserAddresses();

      // Convert models to entities
      final entities = models.map((model) => model.toEntity()).toList();
      return entities;
    } catch (e, stackTrace) {
      log('[AddressRepository] Error: $e\n$stackTrace');
      rethrow;
    }
  }

  @override
  Future<List<CityAddressEntity>> getCities() async {
    try {
      final models = await remoteDataSource.getCities();

      // Convert models to entities
      final entities = models.map((model) => model.toEntity()).toList();
      return entities;
    } catch (e, stackTrace) {
      log('[AddressRepository] Error: $e\n$stackTrace');
      rethrow;
    }
  }

  @override
  Future<List<AreaAddressEntity>> getAreas(String cityId) async {
    try {
      final models = await remoteDataSource.getAreas(cityId);

      // Convert models to entities
      final entities = models.map((model) => model.toEntity()).toList();
      return entities;
    } catch (e, stackTrace) {
      log('[AddressRepository] Error: $e\n$stackTrace');
      rethrow;
    }
  }

  @override
  Future<List<StreetAddressEntity>> getStreets(String areaId) async {
    try {
      final models = await remoteDataSource.getStreets(areaId);

      // Convert models to entities
      final entities = models.map((model) => model.toEntity()).toList();
      return entities;
    } catch (e, stackTrace) {
      log('[AddressRepository] Error: $e\n$stackTrace');
      rethrow;
    }
  }

  @override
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
  }) async {
    try {
      final model = await remoteDataSource.addAddress(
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

       return model.toEntity();
    } catch (e, stackTrace) {
      log('[AddressRepository] Error: $e\n$stackTrace');
      rethrow;
    }
  }
  @override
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
  }) async {
    try {
       await remoteDataSource.updateAddress(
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
    } catch (e, stackTrace) {
      log('[AddressRepository] Error: $e\n$stackTrace');
      rethrow;
    }
  }
  @override
  Future<void> deleteAddress({
    required int addressId,
  }) async {
    try {
      await remoteDataSource.deleteAddress(addressId: addressId);
    } catch (e, stackTrace) {
      log('[AddressRepository] Error: $e\n$stackTrace');
      rethrow;
    }
  }
}
