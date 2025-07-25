import 'dart:developer';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freshBakes/core/utils/app_colors.dart';
import 'package:freshBakes/features/home_layout/presentation/manager/home_layout_cubit.dart';
import 'package:freshBakes/generated/locale_keys.g.dart';
import 'package:freshBakes/injection_container.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:freshBakes/gen/assets.gen.dart';
import 'package:freshBakes/shared_widgets/cached_network_image_widget.dart';
import 'package:lazy_load_scrollview/lazy_load_scrollview.dart';
import '../../../../shared_widgets/custom_app_bar/custom_app_bar.dart';
import '../manager/my_orders_cubit.dart';
import '../widgets/empty_my_orders_wdiget.dart';
import 'my_order_details_screen.dart'; // Import the details screen

class MyOrdersScreen extends StatelessWidget {
  const MyOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<MyOrdersCubit>()..loadOrders( reset: true),
      child: WillPopScope(
        onWillPop: () async {
          context.read<HomeLayoutCubit>().goToHome();
          return false;
        },
        child:Scaffold(
          appBar: CustomAppBar(
            title: LocaleKeys.myOrders.tr(),
            onBackPressed: () {
              context.read<HomeLayoutCubit>().goToHome();
            },
          ),
          body: BlocBuilder<MyOrdersCubit, MyOrdersState>(
            builder: (context, state) {
              if (state is MyOrdersLoading || state is MyOrdersInitial) {
                return Center(child: CircularProgressIndicator( color: AppColors.mainColor,));
              } else if (state is MyOrdersLoaded) {
                final orders = state.orders;

                if (orders.isEmpty) {
                  return Center(
                    child: EmptyMyOrdersWdiget(
                      onButtonPressed: () {
                        context.read<HomeLayoutCubit>().goToHome();
                      },
                    ),
                  );
                }

                return LazyLoadScrollView(
                  onEndOfPage: () {
                    if (state.pagination.nextPage != null) {
                      context.read<MyOrdersCubit>().loadOrders(

                      );
                    }
                  },
                  child: ListView.builder(
                    itemCount: orders.length,
                    itemBuilder: (context, index) {
                      final order = orders[index];
                      String statusText;

                      // Get the current language
                      String languageCode = EasyLocalization.of(context)!.locale.languageCode;

                      // Set the order status text based on the language and status
                      switch (order.status) {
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
                          statusText = order.status;
                          break;
                      }

                      return GestureDetector(
                        onTap: () {
                          // Navigate to the details screen when the order is tapped
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => MyOrderDetailsScreen(orderDetails: order), // Pass order data to the next screen
                            ),
                          );
                        },
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                              child: Text(
                                statusText,
                                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                  fontSize: 16.sp,
                                  color: order.status == 'processing' ? AppColors.mainColor : AppColors.mainTextColor,
                                  decoration: order.status == 'processing' ? TextDecoration.underline : TextDecoration.none,
                                  decorationColor: order.status == 'processing' ? AppColors.mainColor : Colors.transparent,
                                ),
                              ),
                            ),

                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 12.0.w, vertical: 12.h),
                              child: Container(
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
                                  crossAxisAlignment: CrossAxisAlignment.end,

                                children: [
                                  SizedBox(height: 8.h),

                                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [

                                        Row(children: [ Assets.icons.clock.svg(color: AppColors.mainTextColor,width: 20.w,height: 20.w),
                                          SizedBox(width: 8.h),
                                          Text(
                                            order.time,
                                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                                color: AppColors.mainTextColor,
                                                fontSize: 16.sp,
                                                fontWeight: FontWeight.w400),
                                          ),],) ,


                                        Text(
                                          '  ${order.total.toStringAsFixed(2)} ${LocaleKeys.currency.tr()}',
                                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                              color: AppColors.mainTextColor,
                                              fontSize: 16.sp,
                                              fontWeight: FontWeight.w400),
                                        )
                                      ],
                                    ),
                                    SizedBox(height: 12.h),
                                    ListView.builder(
                                      shrinkWrap: true,
                                      physics: NeverScrollableScrollPhysics(),
                                      itemCount: order.products.length,
                                      itemBuilder: (context, productIndex) {
                                        final product = order.products[productIndex];
                                        final orders = order;

                                        return Column(
                                          children: [


                                            Padding(
                                              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                                              child: Row(
                                                children: [
                                                  CachedNetworkImageWidget(
                                                    url: product.image,
                                                    height: 39.w,
                                                    width: 59.w,
                                                    radius: 8.w,
                                                  ),
                                                  SizedBox(width: 10.w),
                                                  Expanded(
                                                    child: Row(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        Expanded(
                                                          flex: 3, // Allow the name to take more space
                                                          child: Text(
                                                            product.name,
                                                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                                              color: AppColors.mainTextColor,
                                                              fontWeight: FontWeight.w300,
                                                              fontSize: 14.sp,
                                                            ),
                                                            overflow: TextOverflow.ellipsis, // Handle overflow
                                                          ),
                                                        ),
                                                        SizedBox(width: 8.w),
                                                        Expanded(
                                                          flex: 1,
                                                          child: Text(
                                                            'x ${product.quantity}',
                                                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                                              color: AppColors.mainTextColor,
                                                              fontWeight: FontWeight.w300,
                                                              fontSize: 14.sp,
                                                            ),
                                                            overflow: TextOverflow.ellipsis, // Handle overflow
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  Text(
                                                    '${product.price} ${LocaleKeys.currency.tr()}',
                                                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                                      color: AppColors.mainTextColor,
                                                      fontWeight: FontWeight.w300,
                                                      fontSize: 14.sp,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            if (productIndex != order.products.length - 1)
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
                                    Padding(
                                      padding: EdgeInsets.symmetric(horizontal: 16.0.w),
                                      child: order.status == 'processing'
                                          ? Assets.icons.myOrder.svg()
                                          : Assets.icons.orderNotProgress.svg(),
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                );
              } else if (state is MyOrdersError) {
                return Center(child: Text(' ${state.error}'));
              } else {
                return Center(
                  child: EmptyMyOrdersWdiget(
                    onButtonPressed: () {
                      context.read<HomeLayoutCubit>().goToHome();
                    },
                  ),
                );
              }
            },
          ),
        ),
      ),
    );
  }
}
