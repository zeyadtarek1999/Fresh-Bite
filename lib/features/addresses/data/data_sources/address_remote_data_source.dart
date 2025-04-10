import 'dart:developer';
import 'package:freshBakes/core/api/api_consumer.dart';
import 'package:freshBakes/core/api/end_points.dart';
import 'package:freshBakes/features/addresses/data/models/add_address_model.dart';
import 'package:freshBakes/features/addresses/data/models/area_model.dart';
import 'package:freshBakes/features/addresses/data/models/streat_address_model.dart';
import 'package:freshBakes/features/addresses/data/models/user_address_model.dart';
import 'package:freshBakes/features/addresses/data/models/city_model.dart';

abstract class AddressRemoteDataSource {
  Future<List<UserAddressModel>> getUserAddresses();
  Future<List<CityAddressModel>> getCities();
  Future<List<AreaAddressModel>> getAreas(String cityId);
  Future<List<StreetAddressModel>> getStreets(String areaId);
  Future<AddAddressModel> addAddress({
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
  required bool isDefault,});

  Future<void> deleteAddress({
    required int addressId,
  });
}

class AddressRemoteDataSourceImpl implements AddressRemoteDataSource {
  final ApiConsumer client;

  AddressRemoteDataSourceImpl({required this.client});

  @override
  Future<List<UserAddressModel>> getUserAddresses() async {
    try {
      final response = await client.get('${EndPoints.baseUrl}${EndPoints.getAddress}');
      log('[API] Get Addresses Response: $response');

      final List<dynamic> data = response['data']['addresses'];
      return data.map((e) => UserAddressModel.fromJson(e)).toList();
    } catch (e, stackTrace) {
      log('[AddressRemoteDataSource] Error: $e\n$stackTrace');
      rethrow;
    }
  }

  @override
  Future<List<CityAddressModel>> getCities() async {
    try {
      final response = await client.get('${EndPoints.baseUrl}${EndPoints.cities}');
      log('[API] Get Cities Response: $response');

      final List<dynamic> data = response['data']['cities'];
      return data.map((e) => CityAddressModel.fromJson(e)).toList();
    } catch (e, stackTrace) {
      log('[AddressRemoteDataSource] Error: $e\n$stackTrace');
      rethrow;
    }
  }

  @override
  Future<List<AreaAddressModel>> getAreas(String cityId) async {
    try {
       final response = await client.get('${EndPoints.baseUrl}${EndPoints.areas}?city=$cityId');
      log('[API] Get Areas Response: $response');

      final List<dynamic> data = response['data']['areas'];
      return data.map((e) => AreaAddressModel.fromJson(e)).toList();
    } catch (e, stackTrace) {
      log('[AddressRemoteDataSource] Error: $e\n$stackTrace');
      rethrow;
    }
  }

  @override
  Future<List<StreetAddressModel>> getStreets(String areaId) async {
    try {
       final response = await client.get('${EndPoints.baseUrl}${EndPoints.streets}?area=$areaId');
      log('[API] Get Streets Response: $response');

      final List<dynamic> data = response['data']['streets'];
      return data.map((e) => StreetAddressModel.fromJson(e)).toList();
    } catch (e, stackTrace) {
      log('[AddressRemoteDataSource] Error: $e\n$stackTrace');
      rethrow;
    }
  }

  @override
  Future<AddAddressModel> addAddress({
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
      final body = {
        'city_id': cityId,
        'area_id': areaId,
        'street_id': streetId,
        'full_address': fullAddress,
        'building_number': buildingNumber,
        'floor': floor,
        'apartment_number': apartmentNumber,
        'lat': lat.toString(),
        'long': long.toString(),
        'is_default': isDefault ? 1 : 0,
      };

      final response = await client.post(
        '${EndPoints.baseUrl}${EndPoints.addresses}',
        body: body,
      );

      log('[API] Add Address Response: $response');

      return AddAddressModel.fromJson(response['data']);
    } catch (e, stackTrace) {
      log('[AddressRemoteDataSource] Error: $e\n$stackTrace');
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
      final body = {
        'city_id': cityId,
        'area_id': areaId,
        'street_id': streetId,
        'full_address': fullAddress,
        'building_number': buildingNumber,
        'floor': floor,
        'apartment_number': apartmentNumber,
        'lat': lat.toString(),
        'long': long.toString(),
        'is_default': isDefault ? 1 : 0,
      };

      final response = await client.patch(
        '${EndPoints.baseUrl}${EndPoints.addresses}/$addressId',
        body: body,
      );

      log('[API] Update Address Response: $response');

     } catch (e, stackTrace) {
      log('[AddressRemoteDataSource] Error: $e\n$stackTrace');
      rethrow;
    }
  }

  @override
  Future<void> deleteAddress({
    required int addressId,
  }) async {
    try {
      final response = await client.delete('${EndPoints.baseUrl}${EndPoints.addresses}/$addressId');
      log('[API] Delete Address Response: $response');
    } catch (e, stackTrace) {
      log('[AddressRemoteDataSource] Error: $e\n$stackTrace');
      rethrow;
    }
  }
}
