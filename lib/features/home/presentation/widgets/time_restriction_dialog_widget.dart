import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:freshBakes/features/home/presentation/manager/home_cubit.dart';
import 'package:freshBakes/gen/assets.gen.dart';
import 'package:freshBakes/generated/locale_keys.g.dart';
import 'package:freshBakes/injection_container.dart';
import 'package:freshBakes/shared_widgets/buttons/elevated_btn_widget.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:freshBakes/core/utils/app_colors.dart';

class TimeRestrictionDialog extends StatelessWidget {
  const TimeRestrictionDialog({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
      ),
      elevation: 6,
      backgroundColor: Colors.white,
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Assets.images.timeRes.image(width: 100.w, height: 100.h),
            SizedBox(height: 12.h),
            Text(
              LocaleKeys.orderTimeTitle.tr(),
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: AppColors.mainTextColor,
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 12.h),
            Text(
              textAlign: TextAlign.center,
              EasyLocalization.of(context)!.locale.languageCode == 'ar'
                  ? getIt<HomeCubit>().settingsEntity!.productListTextAr
                  : getIt<HomeCubit>().settingsEntity!.productListTextEn,              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.mainTextColor,
                fontSize: 14.sp,
              ),
            ),
            SizedBox(height: 20.h),
            CustomElevatedButtonWidget(
              btnWidth: 180.w,
              btnHeight: 48.h,
              text:  LocaleKeys.ok.tr(),
              onPressed: () {
                Navigator.of(context).pop();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.mainColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20.r),
                ),
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
              ),
              textStyle: TextStyle(
                color: Colors.white,
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
