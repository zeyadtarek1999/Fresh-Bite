part of 'my_orders_cubit.dart';

@immutable
abstract class MyOrdersState {}

class MyOrdersInitial extends MyOrdersState {}

class MyOrdersLoading extends MyOrdersState {}

class MyOrdersLoaded extends MyOrdersState {
  final List<OrderEntity> orders;
  final PaginationEntity pagination;

  MyOrdersLoaded({required this.orders, required this.pagination});
}

class MyOrdersError extends MyOrdersState {
  final String error;

  MyOrdersError({required this.error});
}
