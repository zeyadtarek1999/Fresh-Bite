import 'package:flutter/material.dart';
import 'package:freshBakes/core/utils/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class InputTitle extends StatelessWidget {
  final String title;
  final bool topPadding;

  const InputTitle({super.key, required this.title, this.topPadding = true});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 15.h, top: topPadding ? 15.h : 0.h),
      child: Text(
        title,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          fontSize: 16.sp,
          fontWeight: FontWeight.w400,
          color: AppColors.mainTextColor,
        ),
      ),
    );
  }
}
