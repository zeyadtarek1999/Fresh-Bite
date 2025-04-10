import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:freshBakes/gen/assets.gen.dart';
import 'package:freshBakes/generated/locale_keys.g.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:freshBakes/shared_widgets/buttons/elevated_btn_widget.dart';
import 'package:freshBakes/core/utils/app_colors.dart';

class EmptyStateWidget extends StatelessWidget {

  final VoidCallback onButtonPressed;

  const EmptyStateWidget({
    Key? key,

    required this.onButtonPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        /// Image
      Assets.icons.emptyCart.svg(),
        SizedBox(height: 30.h),

        /// Title
        Text(
          LocaleKeys.emptyCartTitle.tr(),
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.w700,color: AppColors.mainTextColor,
            fontSize: 20.sp,
          ),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 15.h),

        /// Subtitle
        Text(
          LocaleKeys.emptyCartSubtitle.tr(),
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            fontSize: 14.sp,
            fontWeight: FontWeight.w300,color: AppColors.mainTextColor,
          ),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 40.h),

        /// Action Button
        CustomElevatedButtonWidget(
          btnWidth: 180.w,
          btnHeight: 45.h,
          text: LocaleKeys.goToProducts.tr(),
          onPressed: onButtonPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.mainColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20.r),
            ),
          ),
          textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: AppColors.white,
            fontWeight: FontWeight.w500,
            fontSize: 16.sp,
          ),
        ),
      ],
    );
  }
}
