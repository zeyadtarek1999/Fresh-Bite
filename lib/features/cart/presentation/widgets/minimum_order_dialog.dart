import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:freshBakes/core/utils/app_colors.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:freshBakes/gen/assets.gen.dart';
import 'package:freshBakes/generated/locale_keys.g.dart';

class CustomMinimumOrderDialog extends StatelessWidget {
  final String minimumOrder;

  const CustomMinimumOrderDialog({Key? key, required this.minimumOrder}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
      ),
      elevation: 8,
      backgroundColor: Colors.white,
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Assets.images.minimum.image(height: 110.h,width: 110.w),
SizedBox(height: 15.h,)
,            /// Title
            Center(
              child: Text(
                LocaleKeys.minimumOrderTitle.tr(),
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: AppColors.mainTextColor,
                  fontSize: 15.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(height: 15.h),

            /// Content message (split into parts)
            Text(
              '${LocaleKeys.minimumOrderPart1.tr()} $minimumOrder ${LocaleKeys.currency.tr()}',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.mainTextColor,
                fontSize: 13.sp,
              ),
            ),
            SizedBox(height: 20.h),

            /// Action Button
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.mainColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20.r),
                ),
                padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 12.h),
              ),
              child: Text(
                LocaleKeys.ok.tr(),
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
