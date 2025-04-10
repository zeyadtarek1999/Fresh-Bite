import 'package:flutter/material.dart';
import 'package:freshBakes/core/utils/app_colors.dart';
import 'package:freshBakes/shared_widgets/buttons/elevated_btn_widget.dart';
import 'package:freshBakes/shared_widgets/buttons/outline_btn_widget.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:freshBakes/generated/locale_keys.g.dart';

class CallCenterPopup extends StatelessWidget {
  final VoidCallback onContinue;
  final VoidCallback onCancel;

  const CallCenterPopup({
    Key? key,
    required this.onContinue,
    required this.onCancel,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15.r),
      ),
      title: Text(
        LocaleKeys.callCenterTitle.tr(),
        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
          color: AppColors.mainTextColor,
          fontWeight: FontWeight.bold,
        ),
        textAlign: TextAlign.center,
      ),
      actions: <Widget>[
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
          child: Column(
            children: [
              CustomElevatedButtonWidget(
                btnWidth: 180.w,
                btnHeight: 45.h,
                text: LocaleKeys.continueBtn.tr(),
                onPressed: onContinue,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.mainColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                ),
                textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.white,
                  fontSize: 14.sp,
                ),
              ),
              SizedBox(height: 12.h),
              CustomOutlineButtonWidget(
                btnWidth: 180.w,
                btnHeight: 45.h,
                text: LocaleKeys.cancelBtn.tr(),
                onPressed: onCancel,
              )
            ],
          ),
        ),
      ],
    );
  }
}
