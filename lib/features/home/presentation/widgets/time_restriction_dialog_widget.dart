import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:FreshBite/features/home/presentation/manager/home_cubit.dart';
import 'package:FreshBite/gen/assets.gen.dart';
import 'package:FreshBite/generated/locale_keys.g.dart';
import 'package:FreshBite/shared_widgets/buttons/elevated_btn_widget.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:FreshBite/core/utils/app_colors.dart';
import 'package:intl/intl.dart';

class TimeRestrictionDialog extends StatelessWidget {
  const TimeRestrictionDialog({super.key});

  String? _formatTime(String? timeString) {
    if (timeString == null || timeString.trim().isEmpty) return null;
    
    try {
      final parts = timeString.split(':');
      if (parts.length >= 2) {
        final hour = int.tryParse(parts[0]) ?? 0;
        final minute = int.tryParse(parts[1]) ?? 0;
        final period = hour >= 12 ? 'PM' : 'AM';
        final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
        return '${displayHour.toString().padLeft(2, '0')}:${parts[1].padLeft(2, '0')} $period';
      }
    } catch (e) {
      return timeString;
    }
    return timeString;
  }

  Widget? _buildTimeWidget(BuildContext context) {
    final cubit = context.read<HomeCubit>();
    final settings = cubit.settingsEntity;
    final isAr = EasyLocalization.of(context)!.locale.languageCode == 'ar';

    final serverText = isAr ? settings?.productListTextAr : settings?.productListTextEn;
    if (serverText != null && serverText.trim().isNotEmpty) {
      return null;
    }

    if ((settings?.dayStart != null && settings?.dayEnd != null) &&
        settings!.dayStart!.trim().isNotEmpty &&
        settings.dayEnd!.trim().isNotEmpty) {
      final formattedStart = _formatTime(settings.dayStart);
      final formattedEnd = _formatTime(settings.dayEnd);
      
      return Container(
        margin: EdgeInsets.symmetric(vertical: 8.h),
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: AppColors.mainColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: AppColors.mainColor.withOpacity(0.2),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.access_time_rounded,
              color: AppColors.mainColor,
              size: 18.sp,
            ),
            SizedBox(width: 8.w),
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    isAr ? 'ساعات الطلب' : 'Ordering Hours',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.hintColor,
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Flexible(
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 4.h),
                          decoration: BoxDecoration(
                            color: AppColors.mainColor,
                            borderRadius: BorderRadius.circular(6.r),
                          ),
                          child: Text(
                            formattedStart ?? settings.dayStart!,
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Colors.white,
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w600,
                            ),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 6.w),
                        child: Icon(
                          Icons.arrow_forward_rounded,
                          size: 14.sp,
                          color: AppColors.mainColor,
                        ),
                      ),
                      Flexible(
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 4.h),
                          decoration: BoxDecoration(
                            color: AppColors.mainColor,
                            borderRadius: BorderRadius.circular(6.r),
                          ),
                          child: Text(
                            formattedEnd ?? settings.dayEnd!,
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Colors.white,
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w600,
                            ),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }
    
    return null;
  }

  String _resolveMessage(BuildContext context) {
    final cubit = context.read<HomeCubit>();
    final settings = cubit.settingsEntity;
    final isAr = EasyLocalization.of(context)!.locale.languageCode == 'ar';

    final serverText = isAr ? settings?.productListTextAr : settings?.productListTextEn;
    if (serverText != null && serverText.trim().isNotEmpty) {
      return serverText;
    }

    if ((settings?.dayStart != null && settings?.dayEnd != null) &&
        settings!.dayStart!.trim().isNotEmpty &&
        settings.dayEnd!.trim().isNotEmpty) {
      return '';
    }

    return isAr ? 'الطلبات غير متاحة الآن.' : 'Ordering is currently unavailable.';
  }

  @override
  Widget build(BuildContext context) {
    final message = _resolveMessage(context);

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
              ),
            ),
            SizedBox(height: 12.h),
            if (message.isNotEmpty)
              Text(
                message,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.mainTextColor,
                ),
              ),
            _buildTimeWidget(context) ?? const SizedBox.shrink(),
            SizedBox(height: 20.h),
            CustomElevatedButtonWidget(
              btnWidth: 180.w,
              btnHeight: 42.h,
              text: LocaleKeys.ok.tr(),
              onPressed: () => Navigator.of(context).pop(),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.mainColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20.r),
                ),
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 2.h),
              ),
              textStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(fontSize: 14.sp,
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
