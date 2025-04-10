import 'package:flutter/material.dart';
import 'package:freshBakes/gen/assets.gen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:freshBakes/shared_widgets/buttons/elevated_btn_widget.dart';
import 'package:freshBakes/core/utils/app_colors.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:freshBakes/generated/locale_keys.g.dart';

class EmptyMyOrdersWdiget extends StatelessWidget {
  final VoidCallback onButtonPressed;

  const EmptyMyOrdersWdiget({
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
        Assets.images.emptyOrder.image(),

        /// Title
        Text(
          LocaleKeys.emptyOrdersTitle.tr(),
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.bold,
            fontSize: 16.sp,
          ),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 10.h),

        /// Subtitle
        Text(
          LocaleKeys.emptyOrdersSubtitle.tr(),
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            fontSize: 14.sp,
            color: Colors.grey,
          ),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 20.h),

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
            fontWeight: FontWeight.w600,
            fontSize: 16.sp,
          ),
        ),
      ],
    );
  }
}
