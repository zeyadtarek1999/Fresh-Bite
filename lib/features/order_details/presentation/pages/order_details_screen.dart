import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:FreshBite/core/utils/app_colors.dart';
import 'package:FreshBite/features/cart/presentation/manager/cart_cubit.dart';
import 'package:FreshBite/features/order_details/presentation/manager/order_details_cubit.dart';
import 'package:FreshBite/gen/assets.gen.dart';
import 'package:FreshBite/injection_container.dart';
import 'package:FreshBite/shared_widgets/custom_app_bar/custom_app_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:FreshBite/generated/locale_keys.g.dart';

import '../widgets/order_address_delivery_details.dart';
import '../widgets/orders_placed_details.dart';
import '../widgets/order_details_summary.dart';
import '../widgets/order_tracking_details.dart';

class OrderDetailsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final orderDetails = getIt<CartCubit>().currentOrder;

    String fullAddress = "${orderDetails?.address.fullAddress}, "
        "${orderDetails?.address.street.name}, "
        "${LocaleKeys.building.tr()} ${orderDetails?.address.buildingNumber}, "
        "${LocaleKeys.floor.tr()} ${orderDetails?.address.floor}, "
        "${LocaleKeys.apartment.tr()} ${orderDetails?.address.apartmentNumber}";

    return Scaffold(
      appBar: CustomAppBar(
        title: LocaleKeys.orderDetailsTitle.tr(),
        onBackPressed: () {
          Navigator.pop(context);
        },
      ),
      body: orderDetails == null
          ? Center(child: CircularProgressIndicator(color: AppColors.mainColor))
          : SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            OrderTrackingDetails(orderId: orderDetails.id.toString() ,createdAt:  orderDetails.createdAt  ),
            SizedBox(height: 16.h),
            Divider(
              color: AppColors.stroke,
              thickness: 0.5,
            ),
            SizedBox(height: 16.h),
            AddressAndDeliveryDetails(
              address: fullAddress,
              phoneNumber: null,
              deliveryDetails: null,
            ),
            SizedBox(height: 16.h),
            OrdersPlacedSection(orderDetails: orderDetails),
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
