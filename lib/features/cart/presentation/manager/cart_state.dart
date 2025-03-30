part of 'cart_cubit.dart';

@immutable
abstract class CartState {}

class CartInitial extends CartState {}

class CartUpdated extends CartState {}
class CartLoading extends CartState {}
class CartItemsLoading extends CartState {}

class CartOrderSuccess extends CartState {
  final OrderEntity order;

  CartOrderSuccess(this.order);
}

class CartError extends CartState {
  final String message;

  CartError(this.message);
}