import 'package:flutter/material.dart';
import 'package:freshBakes/core/enum/alert_enum.dart';
import 'package:freshBakes/gen/assets.gen.dart';
import 'package:freshBakes/shared_widgets/custom_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../utils/app_colors.dart';

class AlertService {
  FToast? _fToast;

  void showAlert({
    required BuildContext context,
    required String title,
    required String subtitle,
    required AlertStatus status,
  }) {
    _fToast ??= FToast()..init(context);

    final isSuccess = status == AlertStatus.success;
    final mainColor = isSuccess ? AppColors.mainColor : AppColors.error;
    final gradientStart = isSuccess ? AppColors.successGradientStart : AppColors.errorGradientStart;
    final gradientEnd = isSuccess ? AppColors.successGradientEnd : AppColors.errorGradientEnd;
    final icon = isSuccess ? Assets.icons.successAlert : Assets.icons.errorAlert;

    _fToast!.showToast(
      gravity: ToastGravity.BOTTOM,
      toastDuration: const Duration(seconds: 5),
      child: Container(
        width: 350.w,
        margin: EdgeInsets.only(bottom: 20.w),
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [gradientStart, gradientEnd],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              offset: Offset(0, 3),
              blurRadius: 8,
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icon container
            isSuccess
                ? icon.svg(height: 30.w)
                : icon.svg(
              height: 30.w,
              colorFilter: const ColorFilter.mode(
                Colors.white,
                BlendMode.srcIn,
              ),
            ),
            SizedBox(width: 12.w),
            // Text content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomTextWidget(
                    text: title,
                    maxLines: 2,
                    textStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      color: AppColors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4.w),
                  CustomTextWidget(
                    text: subtitle,
                    maxLines: 3,
                    textStyle: Theme.of(context).textTheme.bodySmall!.copyWith(
                      color: AppColors.white,
                    ),
                  ),
                ],
              ),
            ),
            // Close button
            InkWell(
              onTap: () => _fToast?.removeCustomToast(),
              child: Padding(
                padding: EdgeInsets.all(8.w),
                child: Assets.icons.close.svg(
                  height: 20.w,
                  colorFilter: ColorFilter.mode(
                    AppColors.white,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
