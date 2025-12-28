import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:FreshBite/core/utils/app_colors.dart';
import 'package:FreshBite/gen/assets.gen.dart';
import 'package:FreshBite/generated/locale_keys.g.dart';
import 'package:FreshBite/shared_widgets/cached_network_image_widget.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../manager/order_details_cubit.dart';
import 'package:FreshBite/features/cart/domain/entities/order_entity.dart';

import 'package:intl/intl.dart';

class OrdersPlacedSection extends StatelessWidget {
  final OrderEntity orderDetails; // Receiving orderDetails from parent

  const OrdersPlacedSection({required this.orderDetails});

  @override
  Widget build(BuildContext context) {
    // Get the current date and time
    String formattedTime = DateFormat('h:mm a').format(DateTime.parse(orderDetails.createdAt));
    final formattedDate = DateFormat('dd/MM/yyyy').format(DateTime.parse(orderDetails.createdAt));

    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.r),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Display order timestamp
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Assets.icons.clock.svg(width: 20.w, height: 20.h),
              SizedBox(width: 8.w),
              Text(
                formattedDate,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.grey,
                  fontWeight: FontWeight.w300,
                  fontSize: 14.sp,
                ),
              ),

              SizedBox(width: 8.w),
              Assets.icons.dividerVertical.svg(),
              SizedBox(width: 8.w),
              Text(
                formattedTime, // Dynamic time
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.grey,
                  fontSize: 14.sp,
                ),
              ),
            ],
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
                    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                    child: Row(
                      children: [
                        CachedNetworkImageWidget(
                          url: order.image, // Product image URL
                          height: 39.w,
                          width: 59.w,
                          radius: 8.w,
                        ),
                        SizedBox(width: 10.w),

                        // Display product name and quantity
                        Expanded(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Use Flexible to handle the product name overflow
                              Flexible(
                                flex: 3,
                                child: Text(
                                  order.name, // Product name
                                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: AppColors.mainTextColor,
                                    fontWeight: FontWeight.w300,
                                    fontSize: 14.sp,
                                  ),
                                  overflow: TextOverflow.ellipsis, // Add this to handle overflow
                                ),
                              ),
                              SizedBox(width: 8.w),
                              // Use Flexible to handle the quantity overflow
                              Flexible(
                                flex: 1,
                                child: Text(
                                  'x ${order.quantity}', // Quantity of the product
                                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: AppColors.mainTextColor,
                                    fontWeight: FontWeight.w300,
                                    fontSize: 14.sp,
                                  ),
                                  overflow: TextOverflow.ellipsis, // Add this to handle overflow
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Display product price
                        Text(
                          '${order.price} ${LocaleKeys.currency.tr()} ', // Product price
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.mainTextColor,
                            fontWeight: FontWeight.w300,
                            fontSize: 14.sp,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Divider between products
                  if (index != orderDetails.products.length - 1)
                    Divider(
                      color: AppColors.dividerColor,
                      thickness: 1,
                      indent: 16.w,
                      endIndent: 16.w,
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
