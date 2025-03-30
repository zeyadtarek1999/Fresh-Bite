part of 'addresses_cubit.dart';

@immutable
abstract class AddressesState {}

class AddressesInitial extends AddressesState {}
class AddressDeleted extends AddressesState {}

class AddressesLoading extends AddressesState {}

class AddressesLoaded extends AddressesState {
  final List<UserAddressEntity> addresses;

  AddressesLoaded({required this.addresses});
}

class AddressesUpdated extends AddressesState {
  final String? governorateId;
  final String? governorateName;
  final String? cityId;
  final String? cityName;
  final String? districtId;
  final String? districtName;
  final String ?address;
  final String? floor;
  final String? apartmentNumber;

  AddressesUpdated({
    this.governorateId,
    this.governorateName,
    this.cityId,
    this.cityName,
    this.districtId,
    this.districtName,
      this.address,
      this.floor,
      this.apartmentNumber,
  });
}

class AddressesError extends AddressesState {
  final String error;

  AddressesError({required this.error});
}

class CitiesLoaded extends AddressesState {
  final List<CityAddressEntity> cities;

  CitiesLoaded({required this.cities});
}

class AreasLoaded extends AddressesState {
  final List<AreaAddressEntity> areas;

  AreasLoaded({required this.areas});
}

class StreetsLoaded extends AddressesState {
  final List<StreetAddressEntity> streets;

  StreetsLoaded({required this.streets});
}

class AddressAdded extends AddressesState {
  final AddAddressEntity address;

  AddressAdded({required this.address});
}
class MapPositionUpdated extends AddressesState {
  final LatLng position;
  final CameraPosition cameraPosition;

  MapPositionUpdated({required this.position, required this.cameraPosition});
}
class LocationConfirmed extends AddressesState {
  final double latitude;
  final double longitude;

  LocationConfirmed({required this.latitude, required this.longitude});
}