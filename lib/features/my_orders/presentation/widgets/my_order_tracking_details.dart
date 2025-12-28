import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
 import 'package:intl/intl.dart';
import 'package:easy_localization/easy_localization.dart';
 import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/custom_stepper.dart';
import '../../../../generated/locale_keys.g.dart';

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

    // Helper function to get professional step subtitle synced with order status
    // Each step displays appropriate text based on the current order status
    String _getStepSubtitle(int stepIndex, String status) {
      switch (stepIndex) {
        case 0: // Step 1: Order Received - Always completed when order exists
        // Step 1 is always completed when order status exists (processing, shipped, or completed)
          return LocaleKeys.stepReceivedSuccess.tr(); // "Order received successfully" / "تم استلام الطلب بنجاح"
        case 1: // Step 2: Out for Delivery
          if (status == 'processing') {
            // Order is being prepared, not yet out for delivery
            return LocaleKeys.stepPreparing.tr(); // "Preparing your order" / "جاري تحضير طلبك"
          } else if (status == 'shipped') {
            // Order is out for delivery - this is the active step
            return LocaleKeys.stepOutForDeliveryActive.tr(); // "Out for delivery" / "الطلب في الطريق"
          } else if (status == 'completed') {
            // Order was delivered, this step is complete
            return LocaleKeys.stepCompleted.tr(); // "Completed" / "تم الإنجاز"
          } else {
            return LocaleKeys.stepWaiting.tr(); // "Waiting" / "في الانتظار"
          }
        case 2: // Step 3: Delivered
          if (status == 'completed') {
            // Order successfully delivered
            return LocaleKeys.stepDeliveredSuccess.tr(); // "Delivered successfully" / "تم التوصيل بنجاح"
          } else if (status == 'shipped') {
            // Order is on the way, not yet delivered
            return LocaleKeys.stepOnTheWay.tr(); // "On the way to you" / "في الطريق إليك"
          } else if (status == 'processing') {
            // Order is still being prepared
            return LocaleKeys.stepWaiting.tr(); // "Waiting" / "في الانتظار"
          } else {
            return LocaleKeys.stepSoon.tr(); // "Soon" / "قريباً"
          }
        default:
          return LocaleKeys.stepSoon.tr();
      }
    }

    // Stepper data for the order tracking steps with professional text synced to status
    List<Map<String, dynamic>> stepData = [
      {
        // Step 1: Order Received - Always completed when order exists
        'title': LocaleKeys.stepReceivedTitle.tr(),
        'subtitle': _getStepSubtitle(0, orderStatus),
        'content': LocaleKeys.stepReceivedContent.tr(),
        'isCompleted': orderStatus == 'processing' || orderStatus == 'completed' || orderStatus == 'shipped',
      },
      {
        // Step 2: Out for Delivery - Completed when shipped or delivered
        'title': LocaleKeys.stepOutForDeliveryTitle.tr(),
        'subtitle': _getStepSubtitle(1, orderStatus),
        'content': LocaleKeys.stepOutForDeliveryContent.tr(),
        'isCompleted': orderStatus == 'shipped' || orderStatus == 'completed',
      },
      {
        // Step 3: Delivered - Only completed when order is delivered
        'title': LocaleKeys.stepDeliveredTitle.tr(),
        'subtitle': _getStepSubtitle(2, orderStatus),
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
