import 'package:flutter/material.dart';
import 'package:freshBakes/core/utils/app_colors.dart';
import 'package:freshBakes/gen/assets.gen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomStepper extends StatelessWidget {
  final List<Map<String, dynamic>> stepData;

  const CustomStepper({Key? key, required this.stepData}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Column(
              children: [
                for (int i = 0; i < stepData.length; i++)
                  Column(
                    children: [
                      IconWithDot(
                        iconPath: stepData[i]['isCompleted']
                            ? Assets.icons.done.path
                            : Assets.icons.checkMark.path,
                        iconColor: stepData[i]['isCompleted']
                            ? Colors.green
                            : Colors.grey,
                      ),
                      if (i < stepData.length - 1) DottedLine(),
                    ],
                  ),
              ],
            ),
            SizedBox(width: 20.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var step in stepData)
                  ContextBox(
                    title: step['title']!,
                    subtitle: step['subtitle']!,
                    content: step['content']!,
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class IconWithDot extends StatelessWidget {
  final String iconPath;
  final Color iconColor;

  const IconWithDot({Key? key, required this.iconPath, required this.iconColor})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      iconPath,
      width: 25.w,
      height: 25.w,
    );
  }
}

class DottedLine extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1.w,
      height: 50.h,
      child: CustomPaint(
        painter: DottedLinePainter(),
      ),
    );
  }
}

class DottedLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.hintColor
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final double dashWidth = 1.0;
    final double dashHeight = 2.0;
    final double gap = 6.0;
    double yPosition = 0.0;

    while (yPosition < size.height) {
      canvas.drawLine(
        Offset(0, yPosition),
        Offset(dashWidth, yPosition),
        paint,
      );
      yPosition += dashWidth + gap;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return false;
  }
}

class ContextBox extends StatelessWidget {
  final String title;
  final String subtitle;
  final String content;

  const ContextBox({
    Key? key,
    required this.title,
    required this.subtitle,
    required this.content,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 20.0.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: AppColors.mainTextColor,
                fontWeight: FontWeight.w400,
                fontSize: 14.sp),
          ),
          SizedBox(height: 10.h),
          Row(
            children: [
              Assets.icons.clock.svg(),
              SizedBox(width: 4.h),
              Text(
                subtitle,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.hintColor,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400),
              ),
            ],
          ),
          SizedBox(height: 10.h),
          // Content text using theme
        ],
      ),
    );
  }
}
