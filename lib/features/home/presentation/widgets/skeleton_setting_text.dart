import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SkeletonSettingText extends StatelessWidget {
  const SkeletonSettingText({super.key});

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: true,
      effect: ShimmerEffect(),
      child: Container(
        height: 20.h,
        width: 150.w,
        color: Colors.grey.shade300,
      ),
    );
  }
}
