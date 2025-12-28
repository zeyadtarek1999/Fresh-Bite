import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:FreshBite/gen/assets.gen.dart';
import 'package:FreshBite/generated/locale_keys.g.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:FreshBite/shared_widgets/cached_network_image_widget.dart';
import 'package:FreshBite/core/utils/app_colors.dart';
import 'package:FreshBite/features/cart/data/models/cart_item.dart';

class CartItemWidget extends StatelessWidget {
  final CartItem item;
  final VoidCallback onRemove;
  final VoidCallback onIncrease;
  final VoidCallback onDecrease;

  const CartItemWidget({
    Key? key,
    required this.item,
    required this.onRemove,
    required this.onIncrease,
    required this.onDecrease,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 5.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.grey.shade300),

         boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 5,
            spreadRadius: 2,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Row(children: [
        /// First Column (Image + Quantity Selector)
        Column(
          children: [
            /// Product Image
            CachedNetworkImageWidget(
              url: item.imageUrl,
              width: 96.w,
              height: 62.h,
              radius: 8.r,
            ),
            SizedBox(height: 8.h),

            /// Quantity Selector
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.mainColor),
                borderRadius: BorderRadius.circular(20.r), // More rounded
              ),
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: onDecrease,
                    child: Icon(Icons.remove,
                        size: 17.w, color: AppColors.stroke),
                  ),
                  SizedBox(width: 10.w),

                  /// Underlined Number
                  Container(
                    decoration: BoxDecoration(
                      border: Border(
                        bottom:
                        BorderSide(color: AppColors.stroke, width: 1),
                      ),
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 6.w),
                    child: Text(
                      item.quantity.toString(),
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 14.sp),
                    ),
                  ),
                  SizedBox(width: 10.w),

                  GestureDetector(
                    onTap: onIncrease,
                    child:
                    Icon(Icons.add, size: 17.w, color: AppColors.stroke),
                  ),
                ],
              ),
            ),
          ],
        ),

        SizedBox(width: 12.w),

        /// Second Column (Details)
        Expanded(
            child:
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              /// Title Row (Product Name + Delete Icon)
              Row(
                children: [
                  /// Product Name
                  Expanded(
                    child: Text(
                      item.name,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ),

                  /// Delete Icon (Now inside the same row)
                  IconButton(
                    icon: Assets.icons.delete.svg(),
                    onPressed: onRemove,
                  ),
                ],
              ),
              SizedBox(height: 2.h),

              /// Rating Row
              Row(
                children: [
                  Icon(Icons.star, color: Colors.amber, size: 16.w),
                  SizedBox(width: 4.w),
                  Text(
                    "5.0",
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: AppColors.hintColor),
                  ),
                ],
              ),
              SizedBox(height: 10.h),

              /// Product Price
              Text(
                '${item.price.toStringAsFixed(2)} ${LocaleKeys.currency.tr()}',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.mainTextColor,
                ),
              ),
            ]))
      ]),
    );
  }
}
