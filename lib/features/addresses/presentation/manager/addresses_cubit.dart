import 'dart:developer';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freshBakes/app.dart';
import 'package:freshBakes/core/enum/alert_enum.dart';
import 'package:freshBakes/core/services/alert_service.dart';
import 'package:freshBakes/features/addresses/domain/entities/add_address_entity.dart';
import 'package:freshBakes/features/addresses/domain/entities/user_address_entity.dart';
import 'package:freshBakes/features/addresses/domain/entities/city_entity.dart';
import 'package:freshBakes/features/addresses/domain/entities/area_entity.dart';
import 'package:freshBakes/features/addresses/domain/entities/streat_address_entity.dart';
import 'package:freshBakes/features/addresses/domain/use_cases/add_address_uc.dart';
import 'package:freshBakes/features/addresses/domain/use_cases/delete_address_uc.dart';
import 'package:freshBakes/features/addresses/domain/use_cases/get_area_uc.dart';
import 'package:freshBakes/features/addresses/domain/use_cases/get_cities_uc.dart';
import 'package:freshBakes/features/addresses/domain/use_cases/get_streat_uc.dart';
import 'package:freshBakes/features/addresses/domain/use_cases/get_user_address_uc.dart';
import 'package:freshBakes/features/addresses/domain/use_cases/update_address_uc.dart';
import 'package:freshBakes/features/home/presentation/manager/home_cubit.dart';
import 'package:freshBakes/features/home_layout/presentation/pages/home_layout.dart';
import 'package:freshBakes/generated/locale_keys.g.dart';
import 'package:freshBakes/injection_container.dart';
import 'package:fluttertoast/fluttertoast.dart';
 import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';
import 'package:meta/meta.dart';

part 'addresses_state.dart';

class AddressesCubit extends Cubit<AddressesState> {
  final GetUserAddressesUseCase getUserAddressesUseCase;
  final GetCitiesUseCase getCitiesUseCase;
  final GetAreasUseCase getAreasUseCase;
  final GetStreetsUseCase getStreetsUseCase;
  final AddAddressUseCase addAddressUseCase;
  final UpdateAddressUseCase updateAddressUseCase;
  final DeleteAddressUseCase deleteAddressUseCase;

  AddressesCubit({
    required this.getUserAddressesUseCase,
    required this.getCitiesUseCase,
    required this.getAreasUseCase,
    required this.getStreetsUseCase,
    required this.addAddressUseCase,
    required this.updateAddressUseCase,
    required this.deleteAddressUseCase,
  }) : super(AddressesInitial());

  // Form variables for the address
  String? selectedGovernorateId;
  String? selectedGovernorateName;
  String? selectedCityId;
  String? selectedCityName;
  String? selectedDistrictId;
  String? selectedDistrictName;
  String address = '';
  String floor = '';
  String apartmentNumber = '';

  // Lists to hold address-related data
  List<UserAddressEntity> addressesVariable = [];
  List<CityAddressEntity> citiesVariable = [];
  List<AreaAddressEntity> areasVariable = [];
  List<StreetAddressEntity> streetsVariable = [];

  TextEditingController addressController = TextEditingController();
  TextEditingController floorController = TextEditingController();
  TextEditingController apartmentNumberController = TextEditingController();

  // Map controller and position
  GoogleMapController? mapController;
  LatLng currentPosition = LatLng(0, 0);
  CameraPosition? cameraPosition;

  /// Load addresses
  Future<void> loadAddresses() async {
    try {
      emit(AddressesLoading());
      addressesVariable = await getUserAddressesUseCase.execute();
      emit(AddressesLoaded(addresses: addressesVariable));
    } catch (e) {
      emit(AddressesError(error: e.toString()));
      rethrow;
    }
  }



  /// Edit an existing address
  void editAddress(int index, UserAddressEntity updatedAddress) {
    addressesVariable[index] = updatedAddress;
    emit(AddressesLoaded(addresses: addressesVariable));
  }

  /// Remove an address
  void removeAddress(int index) {
    addressesVariable.removeAt(index);
    emit(AddressesLoaded(addresses: addressesVariable));
  }

  /// Update the governorate, city, district, and address details
  void updateGovernorate(String? id, String? name) async {
    selectedGovernorateId = id;
    selectedGovernorateName = name;
    log('Governorate selected: $selectedGovernorateName');

    if (selectedGovernorateId != null) {
      await fetchAreas();

      /// Ensure areas are fetched when city is selected
    } else {
      areasVariable.clear();
      streetsVariable.clear();
      emit(AddressesUpdated(
        governorateId: selectedGovernorateId,
        governorateName: selectedGovernorateName,
        cityId: selectedCityId,
        cityName: selectedCityName,
        districtId: selectedDistrictId,
        districtName: selectedDistrictName,
        address: address,
        floor: floor,
        apartmentNumber: apartmentNumber,
      ));
    }

    emit(AddressesUpdated(
      governorateId: selectedGovernorateId,
      governorateName: selectedGovernorateName,
      cityId: selectedCityId,
      cityName: selectedCityName,
      districtId: selectedDistrictId,
      districtName: selectedDistrictName,
      address: address,
      floor: floor,
      apartmentNumber: apartmentNumber,
    ));
  }

  /// Update City and fetch areas
  void updateCity(String? id, String? name) async {
    selectedCityId = id;
    selectedCityName = name;
    log('City selected: $selectedCityName');

    if (selectedCityId != null) {
      await fetchStreets();
    } else {
      areasVariable.clear();
      streetsVariable.clear();
      emit(AddressesUpdated(
        governorateId: selectedGovernorateId,
        governorateName: selectedGovernorateName,
        cityId: selectedCityId,
        cityName: selectedCityName,
        districtId: selectedDistrictId,
        districtName: selectedDistrictName,
        address: address,
        floor: floor,
        apartmentNumber: apartmentNumber,
      ));
    }

    emit(AddressesUpdated(
      governorateId: selectedGovernorateId,
      governorateName: selectedGovernorateName,
      cityId: selectedCityId,
      cityName: selectedCityName,
      districtId: selectedDistrictId,
      districtName: selectedDistrictName,
      address: address,
      floor: floor,
      apartmentNumber: apartmentNumber,
    ));
  }

  /// Update District and fetch streets
  void updateDistrict(String? id, String? name) {
    selectedDistrictId = id;
    selectedDistrictName = name;
    log('District selected: $selectedDistrictName');


    emit(AddressesUpdated(
      governorateId: selectedGovernorateId,
      governorateName: selectedGovernorateName,
      cityId: selectedCityId,
      cityName: selectedCityName,
      districtId: selectedDistrictId,
      districtName: selectedDistrictName,
      address: address,
      floor: floor,
      apartmentNumber: apartmentNumber,
    ));
  }

  void updateAddress(String value) {
    address = value;
    log('Address updated: $address');

    emit(AddressesUpdated(
      governorateId: selectedGovernorateId,
      governorateName: selectedGovernorateName,
      cityId: selectedCityId,
      cityName: selectedCityName,
      districtId: selectedDistrictId,
      districtName: selectedDistrictName,
      address: address,
      floor: floor,
      apartmentNumber: apartmentNumber,
    ));
  }

  void updateFloor(String value) {
    floor = value;

    emit(AddressesUpdated(
      governorateId: selectedGovernorateId,
      governorateName: selectedGovernorateName,
      cityId: selectedCityId,
      cityName: selectedCityName,
      districtId: selectedDistrictId,
      districtName: selectedDistrictName,
      address: address,
      floor: floor,
      apartmentNumber: apartmentNumber,
    ));
  }

  void updateApartmentNumber(String value) {
    apartmentNumber = value;

    emit(AddressesUpdated(
      governorateId: selectedGovernorateId,
      governorateName: selectedGovernorateName,
      cityId: selectedCityId,
      cityName: selectedCityName,
      districtId: selectedDistrictId,
      districtName: selectedDistrictName,
      address: address,
      floor: floor,
      apartmentNumber: apartmentNumber,
    ));
  }


  /// Fetch cities
  Future<void> fetchCities() async {
    try {
      final cities = await getCitiesUseCase.execute();
      citiesVariable = cities;
      emit(CitiesLoaded(cities: citiesVariable));
    } catch (e) {
      emit(AddressesError(error: e.toString()));
    }
  }

  /// Fetch areas based on selected city
  Future<void> fetchAreas() async {
    try {
      log('Fetching areas for city: $selectedGovernorateId');
      final areas = await getAreasUseCase.execute(selectedGovernorateId!);
      areasVariable = areas;
      emit(AreasLoaded(areas: areasVariable));
      log('Areas fetched successfully: $areasVariable');
    } catch (e, stackTrace) {
      log('Error fetching areas: $e\n$stackTrace');
      emit(AddressesError(error: e.toString()));
    }
  }

  /// Fetch streets based on selected area
  Future<void> fetchStreets() async {
    try {
      log('Fetching streets for area: $selectedCityId');
      final streets = await getStreetsUseCase.execute(selectedCityId!);
      streetsVariable = streets;
      emit(StreetsLoaded(streets: streetsVariable));
      log('Streets fetched successfully: $streetsVariable');
    } catch (e, stackTrace) {
      log('Error fetching streets: $e\n$stackTrace');
      emit(AddressesError(error: e.toString()));
    }
  }

  /// Method to get the current location and update the map position


  /// Method to handle camera move and update position
  void onCameraMove(CameraPosition position) {
    currentPosition = position.target;
    cameraPosition = CameraPosition(target: currentPosition, zoom: 15);

    // Print the updated camera position and location
    print('Camera moved to: Latitude: ${currentPosition.latitude}, Longitude: ${currentPosition.longitude}');

    emit(MapPositionUpdated(position: currentPosition, cameraPosition: cameraPosition!));
  }


  /// Method to handle when the camera is idle
  void onCameraIdle(LatLng selectedPosition) {

  }

  /// Method to handle camera position updates
  void setCameraPosition() {
    if (mapController != null) {
      mapController!.animateCamera(
        CameraUpdate.newLatLng(currentPosition),
      );
    }
  }

  // The method to initialize the map controller (set the map controller when map is created)
  void initializeMapController(GoogleMapController controller) {
    mapController = controller;
  }

  /// Update the selected position based on map movements or user actions
  void updateSelectedPosition(LatLng newPosition) {
    currentPosition = newPosition;

    emit(MapPositionUpdated(
      position: currentPosition,
      cameraPosition: CameraPosition(target: currentPosition, zoom: 15),
    ));
  }


  Future<void> getCurrentLocation() async {
    emit(AddressesLoading());

    Location location = Location();

    PermissionStatus permission = await location.requestPermission();

    if (permission == PermissionStatus.granted) {
      LocationData currentLocation = await location.getLocation();
      LatLng devicePosition = LatLng(currentLocation.latitude!, currentLocation.longitude!);
      CameraPosition initialPosition = CameraPosition(
        target: devicePosition,
        zoom: 15.0,
      );

      emit(MapPositionUpdated(position: devicePosition, cameraPosition: initialPosition));
      currentPosition = devicePosition;  // Update the cubit's current position
    } else {
      LatLng fallbackLocation = LatLng(30.057642033902706, 31.37310080230236); // Cairo fallback
      CameraPosition initialPosition = CameraPosition(
        target: fallbackLocation,
        zoom: 15.0,
      );
      emit(MapPositionUpdated(position: fallbackLocation, cameraPosition: initialPosition));
    }
  }




  void confirmLocation( BuildContext context ) async {
    emit(LocationConfirmed(latitude: currentPosition.latitude, longitude: currentPosition.longitude));

    log('Confirmed Location: Latitude: ${currentPosition.latitude}, Longitude: ${currentPosition.longitude}');

    await addAddress(context: context,
      cityId: int.tryParse(selectedGovernorateId ?? '') ?? 0,
      areaId: int.tryParse(selectedCityId ?? '') ?? 0,
      streetId: int.tryParse(selectedDistrictId ?? '') ?? 0,
      fullAddress: addressController.text,
      buildingNumber: addressController.text,
      floor: floorController.text,
      apartmentNumber: apartmentNumberController.text,
      lat: currentPosition.latitude,
      long: currentPosition.longitude,
      isDefault: true,
    );
  }

  Future<void> addAddress({
    required BuildContext context,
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
      emit(AddressesLoading());

      final address = await addAddressUseCase.execute(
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

      emit(AddressAdded(address: address));



        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (_) => HomeLayout()),
              (route) => false,
        );

      Fluttertoast.showToast(
        msg: LocaleKeys.addressAddedSuccess.tr(), // Localized message
        toastLength: Toast.LENGTH_SHORT,  // You can use LENGTH_SHORT or LENGTH_LONG
        gravity: ToastGravity.BOTTOM,     // You can change the position, e.g., TOP, BOTTOM, CENTER
        timeInSecForIosWeb: 1,           // Duration of the toast for iOS/Web
        backgroundColor: Colors.green,    // Green for success
        textColor: Colors.white,          // White text color
        fontSize: 16.0,                   // Font size
      );

    } catch (e) {
      emit(AddressesError(error: e.toString()));
      log('Error adding address: $e');
    }
  }

  Future<void> patchAddress({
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
    required BuildContext context,
  }) async {
    try {
      emit(AddressesLoading());

      // Call the update address use case
      await updateAddressUseCase.execute(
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
print ( 'isdefult  is $isDefault');
      // Emit success and reset the state
      emit(AddressesUpdated());

      // Reset all variables and clear controllers
    await  resetFields();

      // Load updated addresses
      loadAddresses();

      // Fetch updated user addresses in home cubit
      getIt<HomeCubit>().fetchUserAddresses(context);

      // Show success message via Toast
      Fluttertoast.showToast(
        msg: LocaleKeys.addressEditedSuccess.tr(), // Localized message
        toastLength: Toast.LENGTH_SHORT,  // You can use LENGTH_SHORT or LENGTH_LONG
        gravity: ToastGravity.BOTTOM,     // You can change the position, e.g., TOP, BOTTOM, CENTER
        timeInSecForIosWeb: 1,           // Duration of the toast for iOS/Web
        backgroundColor: Colors.green,    // Green for success
        textColor: Colors.white,          // White text color
        fontSize: 16.0,                   // Font size
      );

      // Navigate to HomeLayout
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => HomeLayout()),
            (route) => false,
      );
    } catch (e) {
      emit(AddressesError(error: e.toString()));

      // Show error alert
      getIt<AlertService>().showAlert(
        context: context,
        title: LocaleKeys.error.tr(),
        subtitle: e.toString(),
        status: AlertStatus.error,
      );
    }
  }

  Future<void> resetFields() async {
    // Reset all variables related to the address form
    selectedGovernorateId = null;
    selectedGovernorateName = null;
    selectedCityId = null;
    selectedCityName = null;
    selectedDistrictId = null;
    selectedDistrictName = null;
    address = '';
    floor = '';
    apartmentNumber = '';

    // Clear all text controllers
    addressController.clear();
    floorController.clear();
    apartmentNumberController.clear();
  }

  Future<void> deleteAddress(int addressId) async {
    try {
      emit(AddressesLoading());
       await deleteAddressUseCase.execute(addressId: addressId);
       loadAddresses();
      emit(AddressDeleted());
    } catch (e) {
      emit(AddressesError(error: e.toString()));
    }
  }

  LatLng get selectedPosition => currentPosition;
}