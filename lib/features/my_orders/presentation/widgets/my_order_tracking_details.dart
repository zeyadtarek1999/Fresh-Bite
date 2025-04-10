import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:freshBakes/core/utils/app_colors.dart';
import 'package:intl/intl.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:freshBakes/generated/locale_keys.g.dart';
import '../../../../core/utils/custom_stepper.dart';

class MyOrderTrackingDetails extends StatelessWidget {
  final String orderId;
  final String orderStatus; // The status of the order (processing, shipped, completed)

  const MyOrderTrackingDetails({
    Key? key,
    required this.orderId,
    required this.orderStatus,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final String formattedDateTime = DateFormat('dd/MM/yyyy h:mm a').format(DateTime.now());
    String languageCode = EasyLocalization.of(context)!.locale.languageCode;

    // Set the order status text based on the language and status
    String statusText = '';
    switch (orderStatus) {
      case 'processing':
        statusText = languageCode == 'ar' ? 'قيد التحضير' : 'Processing';
        break;
      case 'shipped':
        statusText = languageCode == 'ar' ? 'جاري الشحن' : 'Shipping';
        break;
      case 'completed':
        statusText = languageCode == 'ar' ? 'مكتمل' : 'Completed';
        break;
      default:
        statusText = orderStatus;
        break;
    }

    // Stepper data for the order tracking steps
    List<Map<String, dynamic>> stepData = [
      {
        'title': LocaleKeys.stepReceivedTitle.tr(),
        'subtitle': orderStatus == 'processing'
            ? LocaleKeys.stepInProgress.tr() // "In Progress" for processing
            : orderStatus == 'shipped'
            ? LocaleKeys.stepSoon.tr() // "Soon" for shipped
            : LocaleKeys.stepReceivedContent.tr(), // Default text for other statuses
        'content': LocaleKeys.stepReceivedContent.tr(),
        'isCompleted': orderStatus == 'processing' || orderStatus == 'completed' || orderStatus == 'shipped',
      },
      {
        'title': LocaleKeys.stepOutForDeliveryTitle.tr(),
        'subtitle': orderStatus == 'shipped'
            ? LocaleKeys.stepInProgress.tr() // "In Progress" for shipped
            : orderStatus == 'processing'
            ? LocaleKeys.stepSoon.tr() // "Soon" for processing
            : LocaleKeys.stepOutForDeliveryContent.tr(), // Default text for other statuses
        'content': LocaleKeys.stepOutForDeliveryContent.tr(),
        'isCompleted': orderStatus == 'shipped' || orderStatus == 'completed',
      },
      {
        'title': LocaleKeys.stepDeliveredTitle.tr(),
        'subtitle': orderStatus == 'completed'
            ? LocaleKeys.stepInProgress.tr() // "In Progress" for completed
            : orderStatus == 'shipped'
            ? LocaleKeys.stepSoon.tr() // "Soon" for shipped
            : LocaleKeys.stepDeliveredContent.tr(), // Default text for other statuses
        'content': LocaleKeys.stepDeliveredContent.tr(),
        'isCompleted': orderStatus == 'completed',
      },
    ];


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
              stepData: stepData,
            ),
          ),
        ],
      ),
    );
  }
}
