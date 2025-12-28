import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'order_details_state.dart';

class OrderDetailsCubit extends Cubit<OrderDetailsState> {
  OrderDetailsCubit() : super(OrderDetailsInitial());

  void loadOrderDetails() async {
    try {
      if (!isClosed) emit(OrderDetailsLoading());

      // Simulating data fetching from an API or local source
      final orderDetails = OrderDetails(
        orderId: "18546",
        statuses: [
          OrderStatus(status: "تم استلام الطلب", time: "9:41", date: "13/1/2025", isActive: true),
          OrderStatus(status: "تم خروج الطلب", time: "10:00", date: "13/1/2025", isActive: false),
          OrderStatus(status: "تم التوصيل", time: "11:00", date: "13/1/2025", isActive: false),
        ],
        customer: Customer(name: "محمد أشرف", phone: "01144012080", address: "15 شارع الفروس، كوتشين النيل، حدائق حلوان، القاهرة"),
        products: [
          Product(name: "شامي كبير 7×", quantity: 1, price: 10, imageUrl: "https://picsum.photos/200/300"),
          Product(name: "بلدي وسط 13×", quantity: 3, price: 10, imageUrl: "https://picsum.photos/200/300"),
          Product(name: "بلدي وسط 13×", quantity: 3, price: 10, imageUrl: "https://picsum.photos/200/300"),
          Product(name: "بلدي وسط 13×", quantity: 3, price: 10, imageUrl: "https://picsum.photos/200/300"),
        ],
        productCost: 100.0,
        deliveryCost: 10.0,
      );

      if (!isClosed) emit(OrderDetailsLoaded(orderDetails: orderDetails));
    } catch (e) {
      if (!isClosed) emit(OrderDetailsError(error: e.toString()));
    }
  }
}
