import 'package:FreshBite/features/my_orders/domain/entities/orders_entity.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:FreshBite/core/utils/app_colors.dart';
import 'package:FreshBite/generated/locale_keys.g.dart';
import 'package:FreshBite/shared_widgets/cached_network_image_widget.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

class MyOrderPlacedSection extends StatelessWidget {
  final OrderEntity orderDetails;

  const MyOrderPlacedSection({super.key, required this.orderDetails});

  @override
  Widget build(BuildContext context) {
     DateTime orderDate;

      orderDate = DateTime.parse(orderDetails.createdAt);


    // Get current date for comparison
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final orderDay = DateTime(orderDate.year, orderDate.month, orderDate.day);

    // Format date and time
    final formattedTime = DateFormat('h:mm a').format(orderDate);
    final formattedDate = DateFormat('dd/MM/yyyy').format(orderDate);
    final isToday = today == orderDay;
    final isYesterday = yesterday == orderDay;

    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.15),
            spreadRadius: 1,
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Display order timestamp with professional styling
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
            decoration: BoxDecoration(
              color: AppColors.mainColor.withOpacity(0.08),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(
                  Icons.access_time_rounded,
                  size: 18.sp,
                  color: AppColors.mainColor,
                ),
                SizedBox(width: 10.w),
                Text(
                  formattedDate,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.grey,
                    fontWeight: FontWeight.w300,
                    fontSize: 14.sp,
                  ),
                ),


                SizedBox(width: 12.w),
                Container(
                  width: 1,
                  height: 16.h,
                  color: AppColors.stroke.withOpacity(0.3),
                ),
                SizedBox(width: 12.w),
                Text(
                  formattedTime,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.mainColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 14.sp,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 16.h),

          // ListView for displaying products in the order
          ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: orderDetails.products.length, // Accessing the products from the order details
            itemBuilder: (context, index) {
              final order = orderDetails.products[index];

              return Column(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 0.w, vertical: 10.h),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Product image with professional styling
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10.r),
                          child: CachedNetworkImageWidget(
                            url: order.image,
                            height: 55.w,
                            width: 55.w,
                            radius: 10.r,
                          ),
                        ),
                        SizedBox(width: 12.w),

                        // Display product name, quantity, and price
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Product name
                              Text(
                                order.name,
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: AppColors.mainTextColor,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 15.sp,
                                  height: 1.3,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              SizedBox(height: 6.h),
                              // Quantity and price row
                              Row(
                                children: [
                                  Container(
                                    padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                                    decoration: BoxDecoration(
                                      color: AppColors.stroke.withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(6.r),
                                    ),
                                    child: Text(
                                      'x${order.quantity}',
                                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                        color: AppColors.mainTextColor,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 12.sp,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 8.w),
                                  Text(
                                    '${order.price} ${LocaleKeys.currency.tr()}',
                                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                      color: AppColors.mainColor,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14.sp,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Divider between products
                  if (index != orderDetails.products.length - 1)
                    Padding(
                      padding: EdgeInsets.only(top: 10.h),
                      child: Divider(
                        color: AppColors.dividerColor.withOpacity(0.5),
                        thickness: 1,
                        height: 1,
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
