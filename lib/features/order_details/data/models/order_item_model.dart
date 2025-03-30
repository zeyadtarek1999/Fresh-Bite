class OrderItem {
  final String name;
  final String quantity;
  final String price;
  final String imageUrl;

  OrderItem({
    required this.name,
    required this.quantity,
    required this.price,
    required this.imageUrl,
  });
}

class OrderDetails {
  final String orderId;
  final List<OrderStatus> statuses;
  final Customer customer;
  final List<Product> products;
  final double productCost;
  final double deliveryCost;

  OrderDetails({
    required this.orderId,
    required this.statuses,
    required this.customer,
    required this.products,
    required this.productCost,
    required this.deliveryCost,
  });
}

class OrderStatus {
  final String status;
  final String time;
  final String date;
  final bool isActive;

  OrderStatus({
    required this.status,
    required this.time,
    required this.date,
    required this.isActive,
  });
}

class Customer {
  final String name;
  final String phone;
  final String address;

  Customer({
    required this.name,
    required this.phone,
    required this.address,
  });
}

class Product {
  final String name;
  final int quantity;
  final double price;

  Product({
    required this.name,
    required this.quantity,
    required this.price,
  });
}
