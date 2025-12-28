import 'package:FreshBite/injection_container.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:FreshBite/gen/assets.gen.dart';
import 'package:FreshBite/generated/locale_keys.g.dart';
import 'package:FreshBite/shared_widgets/buttons/custom_elevator_button_with_icon.dart';
import 'package:FreshBite/shared_widgets/cached_network_image_widget.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:FreshBite/core/utils/app_colors.dart';
import 'package:FreshBite/features/home/presentation/manager/home_cubit.dart';
import 'package:FreshBite/features/home/domain/entities/products_entity.dart';

class ProductCard extends StatelessWidget {
  final ProductEntity product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(builder: (BuildContext context, HomeState state) {
      final HomeCubit homeCubit = getIt<HomeCubit>();

      // Get the current quantity of the product in the cart
      int quantityInCart = homeCubit.addedToCart[product.id.toString()] ?? 0;

      return Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: Colors.grey.shade300),
          color: Colors.white,
          boxShadow: <BoxShadow>[
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              blurRadius: 5,
              spreadRadius: 1,
              offset: Offset(0, 3),
            ),
          ],
        ),
        padding: EdgeInsets.all(12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: <Widget>[
            /// Product Image
            Center(
              child: CachedNetworkImageWidget(
                url: product.image,
                height: 100.h,
                width: 200.w,
                radius: 10.r,
              ),
            ),
            SizedBox(height: 12.h),

            /// Rating Row
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: <Widget>[
                Icon(Icons.star, color: Colors.amber, size: 16.w),
                SizedBox(width: 4.w),
                Text(
                  '5.0',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontSize: 12.sp,color: Colors.grey,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            SizedBox(height: 8.h),

            /// Product Name
            Align(
              alignment:  EasyLocalization.of(context)!.locale.languageCode == 'ar'
                  ? Alignment.centerRight :Alignment.centerLeft ,
              child: Text(
                product.name,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.right,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            SizedBox(height: 6.h),

            /// Product Price
            Align(
              alignment:  EasyLocalization.of(context)!.locale.languageCode == 'ar'
                  ? Alignment.centerRight :Alignment.centerLeft ,
              child: Text(
                '${product.price} ${LocaleKeys.currency.tr()}',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontSize: 12.sp,
                  color: Colors.black,
                ),
                textAlign: TextAlign.right,
              ),
            ),
            SizedBox(height: 12.h),

            /// Add to Cart Button / Quantity Controls
            Flexible(
              child: quantityInCart > 0
                  ? Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  /// Minus Button
                  IconButton(
                    icon: Icon(Icons.remove, size: 18.sp, color: AppColors.mainColor),
                    onPressed: () {
                      if (quantityInCart > 1) {
                        homeCubit.decreaseQuantity(product);  // Decrease quantity
                      } else {
                        homeCubit.removeFromCart(product);  // Remove product if quantity is 1
                      }
                    },
                  ),
                  Text(
                    '$quantityInCart',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.mainColor,
                    ),
                  ),
                  /// Plus Button
                  IconButton(
                    icon: Icon(Icons.add, size: 18.sp, color: AppColors.mainColor),
                    onPressed: () {
                      homeCubit.increaseQuantity(product);  // Increase quantity
                    },
                  ),
                ],
              )
                  : CustomElevatedButtonWithSvgIconWidget(
                btnWidth: double.infinity,
                btnHeight: 32.h,
                text: LocaleKeys.add.tr(),
                svgIconPath: Assets.icons.cartIcon.path,
                iconColor: AppColors.white,
                onPressed: homeCubit.isOrderAllowed
                    ? () {
                  homeCubit.toggleAddToCart(product, context);
                }
                    : () {
                  homeCubit.showTimeRestrictionDialog(context);
                },



                style: ElevatedButton.styleFrom(
                  backgroundColor: homeCubit.isOrderAllowed
                      ? AppColors.mainColor
                      : Colors.grey,

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
}
