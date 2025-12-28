import 'package:bloc/bloc.dart';
import 'package:FreshBite/features/my_orders/domain/use_cases/fetch_my_order_uc.dart';
import 'package:FreshBite/features/my_orders/domain/entities/orders_entity.dart';
import 'package:meta/meta.dart';

part 'my_orders_state.dart';

class MyOrdersCubit extends Cubit<MyOrdersState> {
  final FetchOrdersUseCase fetchOrdersUseCase;

 /// Pagination state
  int? nextPage = 1;
  List <OrderEntity> ordersList = [];

  MyOrdersCubit({required this.fetchOrdersUseCase}) : super(MyOrdersInitial());



  Future<void> loadOrders({bool reset = false}) async {
    try {
      if (reset) {
        print('Resetting orders...');
        nextPage = 1;
        ordersList.clear();
        if (!isClosed) emit(MyOrdersLoading());
      }

      if (nextPage != null) {
        print('Fetching orders for page $nextPage...');
        final OrdersWithPaginationEntity response =
        await fetchOrdersUseCase.execute(page: nextPage!, limit: 10);
        ordersList.addAll(response.orders);
        nextPage = response.pagination.nextPage;

        if (!isClosed) emit(MyOrdersLoaded(
          orders:ordersList,
          pagination: response.pagination,
        ));
        print('Orders loaded successfully for page $nextPage');
      } else {
        if (!isClosed) emit(MyOrdersLoaded(
          orders: [],
          pagination: PaginationEntity(currentPage: 1, totalPages: 1),
        ));
        print('No more data to fetch');
      }
    } catch (e) {
      if (!isClosed) emit(MyOrdersError(error: e.toString()));
      print('Error loading orders: $e');
    }
  }
}
