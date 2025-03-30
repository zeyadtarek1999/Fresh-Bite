import 'package:bloc/bloc.dart';
import 'package:bakeHouse/features/my_orders/domain/use_cases/fetch_my_order_uc.dart';
import 'package:bakeHouse/features/my_orders/domain/entities/orders_entity.dart';
import 'package:meta/meta.dart';

part 'my_orders_state.dart';

class MyOrdersCubit extends Cubit<MyOrdersState> {
  final FetchOrdersUseCase fetchOrdersUseCase;

 /// Pagination state
  int? nextPage = 1;

  MyOrdersCubit({required this.fetchOrdersUseCase}) : super(MyOrdersInitial());

  void loadOrders({required int page, required int limit, bool reset = false}) async {
    try {
      emit(MyOrdersLoading());

      if (reset) {
        nextPage = 1;
       /// Clear the previous orders if the pagination is reset
        emit(MyOrdersInitial());
      }

      if (nextPage != null) {
       /// Fetch the orders with pagination
        final ordersWithPagination = await fetchOrdersUseCase.execute(page: nextPage!, limit: limit);

       /// Check if the nextPage is null (meaning there's no more data to fetch)
        nextPage = ordersWithPagination.pagination.nextPage;

       /// Fetch orders and emit the state with the loaded orders and pagination data
        emit(MyOrdersLoaded(
          orders: ordersWithPagination.orders,
          pagination: ordersWithPagination.pagination,
        ));
      } else {
       /// No more data, return an empty list
        emit(MyOrdersLoaded(
          orders: [],
          pagination: PaginationEntity(currentPage: 1, totalPages: 1),
        ));
      }
    } catch (e) {
     /// In case of error, emit an error state
      emit(MyOrdersError(error: e.toString()));
    }
  }
}
