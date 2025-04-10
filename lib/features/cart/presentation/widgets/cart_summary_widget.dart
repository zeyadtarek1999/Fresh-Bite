import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:freshBakes/generated/locale_keys.g.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:freshBakes/core/utils/app_colors.dart';

class CartSummaryWidget extends StatelessWidget {
  final double productCost;
  final double deliveryCost;
  final VoidCallback onCheckout;

  const CartSummaryWidget({
    Key? key,
    required this.productCost,
    required this.deliveryCost,
    required this.onCheckout,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double totalCost = productCost + deliveryCost;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        /// Product Cost Row
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Text(
              LocaleKeys.productCost.tr(),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontSize: 14.sp,
                fontWeight: FontWeight.w300,
                color: AppColors.mainTextColor, 
              ),
            ),
            Text(
              '${productCost.toStringAsFixed(2)} ${LocaleKeys.currency.tr()}',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontSize: 14.sp,
                fontWeight: FontWeight.w300,
                color: AppColors.mainTextColor,
              ),
            ),
          ],
        ),
        SizedBox(height: 10.h),

        /// Delivery Cost Row
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Text(
              LocaleKeys.deliveryCost.tr(),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontSize: 14.sp,
                fontWeight: FontWeight.w300,
                color: AppColors.mainTextColor,
              ),
            ),
            Text(
              '${deliveryCost.toStringAsFixed(2)} ${LocaleKeys.currency.tr()}',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontSize: 14.sp,
                fontWeight: FontWeight.w300,
                color: AppColors.mainTextColor,
              ),
            ),
          ],
        ),
        SizedBox(height: 10.h),

        /// Total Cost Row
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Text(
              LocaleKeys.totalCost.tr(),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,  
                color: AppColors.mainTextColor,
              ),
            ),
            Text(
              '${totalCost.toStringAsFixed(2)} ${LocaleKeys.currency.tr()}',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,  
                color: AppColors.mainTextColor,
              ),
            ),
          ],
        ),
        SizedBox(height: 20.h),
      ],
    );
  }
}
