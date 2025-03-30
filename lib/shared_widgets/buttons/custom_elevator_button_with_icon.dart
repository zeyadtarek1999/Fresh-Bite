import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../custom_text.dart';

class CustomElevatedButtonWithSvgIconWidget extends StatelessWidget {
  final double btnWidth;
  final double btnHeight;
  final String text;
  final VoidCallback onPressed;
  final String svgIconPath;
  final ButtonStyle? style;
  final TextStyle? textStyle;
  final Color? iconColor;
  final double? iconSize;

  const CustomElevatedButtonWithSvgIconWidget({
    Key? key,
    required this.btnWidth,
    required this.btnHeight,
    required this.text,
    required this.onPressed,
    required this.svgIconPath,
    this.style,
    this.textStyle,
    this.iconColor,
    this.iconSize,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: btnWidth,
      height: btnHeight,
      child: ElevatedButton(
        onPressed: onPressed,
        style: style ?? Theme.of(context).elevatedButtonTheme.style,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              svgIconPath,
              width: iconSize ?? 18.w,
              height: iconSize ?? 18.w,
              color: iconColor ??null,
            ),
            SizedBox(width: 8.w),
            Flexible(
              child: CustomTextWidget(
                text: text,
                textStyle: textStyle ??
                    Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.white,
                      fontSize: 14.sp,
                    ),
                maxLines: 1,
               ),
            ),
          ],
        ),
      ),
    );
  }
}
