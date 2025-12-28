import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:FreshBite/core/utils/app_colors.dart';
import 'package:intl/intl.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:FreshBite/generated/locale_keys.g.dart';
import '../../../../core/utils/custom_stepper.dart';

class OrderTrackingDetails extends StatelessWidget {
  final String orderId;
  final String createdAt; // Add this parameter

  const OrderTrackingDetails({
    Key? key,
    required this.orderId,
    required this.createdAt, // Add this to constructor
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Parse the createdAt string to DateTime, then format it
    final String formattedDateTime = DateFormat('dd/MM/yyyy h:mm a').format(
      DateTime.parse(createdAt),
    );

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(12.w),
      margin: EdgeInsets.symmetric(vertical: 8.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.r),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.15),
            spreadRadius: 2.r,
            blurRadius: 5.r,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Order ID Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                LocaleKeys.orderTracking.tr(),
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w300,
                  fontSize: 14.sp,
                ),
              ),
              Text(
                '#$orderId',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w400,
                  color: AppColors.hintColor,
                  fontSize: 14.sp,
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),

          /// Stepper
          SizedBox(
            width: double.infinity,
            height: 230.h,
            child: CustomStepper(
              stepData: [
                {
                  'title': LocaleKeys.stepReceivedTitle.tr(),
                  'subtitle': formattedDateTime,
                  'content': LocaleKeys.stepReceivedContent.tr(),
                  'isCompleted': true,
                },
                {
                  'title': LocaleKeys.stepOutForDeliveryTitle.tr(),
                  'subtitle': LocaleKeys.stepSoon.tr(),
                  'content': LocaleKeys.stepOutForDeliveryContent.tr(),
                  'isCompleted': false,
                },
                {
                  'title': LocaleKeys.stepDeliveredTitle.tr(),
                  'subtitle': LocaleKeys.stepSoon.tr(),
                  'content': LocaleKeys.stepDeliveredContent.tr(),
                  'isCompleted': false,
                },
              ],
            ),
          ),
        ],
      ),
    );
  }
}
