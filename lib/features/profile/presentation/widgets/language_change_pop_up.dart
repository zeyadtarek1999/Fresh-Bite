import 'package:flutter/material.dart';
import 'package:freshBakes/core/utils/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:easy_localization/easy_localization.dart';

class LanguageChangePopup extends StatelessWidget {
  final VoidCallback onArabicSelected;
  final VoidCallback onEnglishSelected;

  const LanguageChangePopup({
    Key? key,
    required this.onArabicSelected,
    required this.onEnglishSelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15.r),
      ),

      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _LanguageOption(
            text: 'العربية',
            onTap: () {
              onArabicSelected();
              context.setLocale(const Locale('ar')); /// Change to Arabic
            },
          ),
          _LanguageOption(
            text: 'English',
            onTap: () {
              onEnglishSelected();
              context.setLocale(const Locale('en')); /// Change to English
            },
          ),
        ],
      ),
    );
  }
}

class _LanguageOption extends StatelessWidget {
  final String text;
  final VoidCallback onTap;

  const _LanguageOption({
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        side: BorderSide(color: AppColors.dividerColor),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.r),
        ),
        backgroundColor: Colors.transparent,
        minimumSize: Size(180.w, 45.h),
      ),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          text,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w400,
            fontSize: 16.sp,
            color: AppColors.mainTextColor,
          ),
        ),
      ),
    );
  }
}
