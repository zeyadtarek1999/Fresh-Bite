import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:carousel_slider/carousel_slider.dart';

class SkeletonBannerWidget extends StatelessWidget {
  const SkeletonBannerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: true,
      effect: ShimmerEffect(
        baseColor: Colors.grey.shade200,
        highlightColor: Colors.grey.shade50,
      ),
      child: CarouselSlider.builder(
        itemCount: 3, // Show 3 skeleton banners
        itemBuilder: (context, index, realIndex) {
          return Container(
            width: double.infinity,
            height: 150.h,
            margin: EdgeInsets.symmetric(horizontal: 4.w),
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(12.r),
            ),
          );
        },
        options: CarouselOptions(
          aspectRatio: 2.0,
          viewportFraction: 0.84,
          autoPlay: false,
          enlargeCenterPage: false,
        ),
      ),
    );
  }
}
