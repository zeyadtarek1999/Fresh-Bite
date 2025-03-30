class myOrder {
  final String name;
  final String quantity;
  final double price;
  final String imageUrl;

  myOrder({
    required this.name,
    required this.quantity,
    required this.price,
    required this.imageUrl,
  });
}

class Category {
  final String name;
  final List<myOrder> products;
  final bool isProcessing;

  Category({
    required this.name,
    required this.products,
    required this.isProcessing,
  });
}