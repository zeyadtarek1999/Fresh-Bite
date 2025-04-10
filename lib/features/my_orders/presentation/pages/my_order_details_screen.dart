import 'package:freshBakes/features/my_orders/domain/entities/orders_entity.dart';
import 'package:freshBakes/features/my_orders/presentation/widgets/my_order_placed_section.dart';
import 'package:freshBakes/features/my_orders/presentation/widgets/my_order_tracking_details.dart';
 import 'package:freshBakes/features/order_details/presentation/widgets/order_address_delivery_details.dart';
import 'package:freshBakes/features/order_details/presentation/widgets/order_details_summary.dart';
 import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freshBakes/core/utils/app_colors.dart';
import 'package:freshBakes/gen/assets.gen.dart';

import 'package:freshBakes/shared_widgets/custom_app_bar/custom_app_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:freshBakes/generated/locale_keys.g.dart';



class MyOrderDetailsScreen extends StatelessWidget {
  final OrderEntity orderDetails;

  const MyOrderDetailsScreen({super.key, required this.orderDetails});

  @override
  Widget build(BuildContext context) {
    String fullAddress = "${orderDetails.address?.fullAddress}, "
        "${orderDetails.address.street.name}, "
        "${LocaleKeys.building.tr()} ${orderDetails.address.buildingNumber}, "
        "${LocaleKeys.floor.tr()} ${orderDetails.address.floor}, "
        "${LocaleKeys.apartment.tr()} ${orderDetails.address.apartmentNumber}";

    return Scaffold(
      appBar: CustomAppBar(
        title: LocaleKeys.orderDetailsTitle.tr(),
        onBackPressed: () {
          Navigator.pop(context);
        },
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MyOrderTrackingDetails(orderId: orderDetails.id.toString(),orderStatus: orderDetails.status,),
            SizedBox(height: 16.h),
            Divider(
              color: AppColors.stroke,
              thickness: 0.5,
            ),
            SizedBox(height: 16.h),
            AddressAndDeliveryDetails(
              address: fullAddress,
              phoneNumber: orderDetails.delivery?.user?.phone ?? null,  // If delivery is null, use null for phoneNumber
              deliveryDetails: orderDetails.delivery?.user?.name ?? null,  // If delivery is null, use null for deliveryDetails

            ),
            SizedBox(height: 16.h),
            MyOrderPlacedSection(orderDetails: orderDetails),
            SizedBox(height: 20.h),
            OrderDetailsSummary(
              productCost: orderDetails.subtotal,
              deliveryCost: orderDetails.shipping,
            ),
            SizedBox(height: 25.h),

            Center(child: Assets.icons.delivaryImage.svg(height: 250.h,width: 400.w)),
            SizedBox(height: 25.h),

          ],
        ),
      ),
    );
  }
}
