part of 'home_cubit.dart';

@immutable
abstract class HomeState {}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
 final List<CategoryWithProductsEntity> products;
 final int? selectedCategoryId; // This is the new property

 HomeLoaded(this.products, {this.selectedCategoryId});
}
class HomeProductsLoading extends HomeState {
 final int? selectedCategoryId;
 HomeProductsLoading({required this.selectedCategoryId});
}
class HomeError extends HomeState {
 final String message;

 HomeError(this.message);
}

class HomeProductUpdated extends HomeState {}
class HomeTimeChecked extends HomeState {}
class HomeAddressesUpdated extends HomeState {
  final List<UserAddressEntity> addresses;
  
  HomeAddressesUpdated(this.addresses);
}

