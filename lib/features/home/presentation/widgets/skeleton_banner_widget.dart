import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SkeletonBannerWidget extends StatelessWidget {
  const SkeletonBannerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: true, // Enables the shimmer effect
      effect: ShimmerEffect(), // Use the ShimmerEffect for animated shimmer
      child: Container(
        width: double.infinity,
        height: 150.h,
        decoration: BoxDecoration(
          color: Colors.grey.shade300, // Light grey background color for skeleton
          borderRadius: BorderRadius.circular(10.r),
        ),
      ),
    );
  }
}
