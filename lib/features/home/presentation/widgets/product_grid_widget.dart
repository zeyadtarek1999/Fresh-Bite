import 'package:flutter/material.dart';
import 'package:FreshBite/features/home/domain/entities/products_entity.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:FreshBite/features/home/presentation/widgets/product_card_widget.dart';

class ProductGrid extends StatefulWidget {
  final List<ProductEntity> products;

  const ProductGrid({Key? key, required this.products}) : super(key: key);

  @override
  State<ProductGrid> createState() => _ProductGridState();
}

class _ProductGridState extends State<ProductGrid>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _hasAnimated = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 700),
      vsync: this,
    );
    
    // Start animation immediately with no delay
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && !_hasAnimated && widget.products.isNotEmpty) {
        _hasAnimated = true;
        _controller.forward();
      }
    });
  }

  @override
  void didUpdateWidget(ProductGrid oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Only animate new products when list actually changes (category filter, load more)
    // Don't re-animate on every rebuild
    final productsChanged = oldWidget.products.length != widget.products.length ||
        (widget.products.isNotEmpty && 
         oldWidget.products.isNotEmpty &&
         oldWidget.products.first.id != widget.products.first.id);
    
    if (productsChanged && widget.products.isNotEmpty) {
      // Only re-animate if we've already animated once (not initial load)
      if (_hasAnimated && oldWidget.products.isNotEmpty) {
        _controller.reset();
        _hasAnimated = false;
        // Smooth re-animation for product updates
        Future.delayed(const Duration(milliseconds: 200), () {
          if (mounted && !_hasAnimated) {
            _hasAnimated = true;
            _controller.forward();
          }
        });
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true, // To allow the grid to take only as much space as needed
      physics: const NeverScrollableScrollPhysics(),  // Disable scrolling within the GridView
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, // Two products per row
        crossAxisSpacing: 10.w,  // Horizontal space between products
        mainAxisSpacing: 10.h,   // Vertical space between products
        childAspectRatio: 0.67,   // Adjust to fit the card size (optional)
      ),
      itemCount: widget.products.length,  // List all products
      itemBuilder: (BuildContext context, int index) {
        final product = widget.products[index];
        return _AnimatedProductCard(
          product: product,
          index: index,
          animation: _controller,
        );
      },
    );
  }
}

class _AnimatedProductCard extends StatelessWidget {
  final ProductEntity product;
  final int index;
  final Animation<double> animation;

  const _AnimatedProductCard({
    required this.product,
    required this.index,
    required this.animation,
  });

  @override
  Widget build(BuildContext context) {
    // Fast staggered animation (delay each item by 35ms for quick appearance)
    final delay = index * 0.035;
    final endDelay = (delay + 0.3).clamp(0.0, 1.0);
    
    final fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: animation,
        curve: Interval(
          delay.clamp(0.0, 1.0),
          endDelay,
          curve: Curves.easeOutQuart,
        ),
      ),
    );

    final slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: animation,
        curve: Interval(
          delay.clamp(0.0, 1.0),
          endDelay,
          curve: Curves.easeOutQuart,
        ),
      ),
    );

    final scaleAnimation = Tween<double>(
      begin: 0.85,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: animation,
        curve: Interval(
          delay.clamp(0.0, 1.0),
          endDelay,
          curve: Curves.easeOutQuart,
        ),
      ),
    );

    return FadeTransition(
      opacity: fadeAnimation,
      child: SlideTransition(
        position: slideAnimation,
        child: ScaleTransition(
          scale: scaleAnimation,
          child: ProductCard(product: product),
        ),
      ),
    );
  }
}
