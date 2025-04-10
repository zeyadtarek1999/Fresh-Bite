import 'package:flutter/material.dart';
import 'package:freshBakes/core/utils/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../custom_text.dart';

class CustomOutlineButtonWidget extends StatelessWidget {
  const CustomOutlineButtonWidget({
    super.key,
    required this.btnWidth,
    required this.btnHeight,
    required this.text,
    required this.onPressed,
    this.style,
    this.textStyle,
  });

  final double btnWidth;
  final double btnHeight;
  final String text;
  final VoidCallback onPressed;
  final ButtonStyle? style;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: btnHeight,
      width: btnWidth,
      child: OutlinedButton(
        onPressed: onPressed,
        style: style ?? OutlinedButton.styleFrom(
          side: BorderSide(color: AppColors.mainColor), // Border color
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.r), // Rounded corners
          ),
          backgroundColor: Colors.transparent, // Ensures no background
        ),
        child: CustomTextWidget(
          text: text,
          textStyle: textStyle ?? Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: AppColors.mainColor, // Text color
            fontSize: 14.sp, // Responsive font size
          ),
        ),
      ),
    );
  }
}
