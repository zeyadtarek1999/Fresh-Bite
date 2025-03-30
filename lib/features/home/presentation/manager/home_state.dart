part of 'home_cubit.dart';

@immutable
abstract class HomeState {}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
 final List<CategoryWithProductsEntity> products;

 HomeLoaded(this.products);
}

class HomeError extends HomeState {
 final String message;

 HomeError(this.message);
}

class HomeProductUpdated extends HomeState {}
class HomeTimeChecked extends HomeState {}
