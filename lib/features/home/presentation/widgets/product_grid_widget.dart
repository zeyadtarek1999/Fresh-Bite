import 'package:flutter/material.dart';
import 'package:freshBakes/features/home/domain/entities/products_entity.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:freshBakes/features/home/presentation/widgets/product_card_widget.dart';

class ProductGrid extends StatelessWidget {
  final List<ProductEntity> products;

  const ProductGrid({Key? key, required this.products}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true, // To allow the grid to take only as much space as needed
      physics: NeverScrollableScrollPhysics(),  // Disable scrolling within the GridView
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, // Two products per row
        crossAxisSpacing: 10.w,  // Horizontal space between products
        mainAxisSpacing: 10.h,   // Vertical space between products
        childAspectRatio: 0.67,   // Adjust to fit the card size (optional)
      ),
      itemCount: products.length,  // List all products
      itemBuilder: (BuildContext context, int index) {
        final product = products[index];
        return ProductCard(product: product);  // Display the product card
      },
    );
  }
}
