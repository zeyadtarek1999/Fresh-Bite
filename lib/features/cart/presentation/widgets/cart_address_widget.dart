import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:bakeHouse/config/routes/app_routes.dart';
import 'package:bakeHouse/gen/assets.gen.dart';
import 'package:bakeHouse/generated/locale_keys.g.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bakeHouse/core/utils/app_colors.dart';

class AddressWidget extends StatelessWidget {
  final String name;
  final String phone;
  final String address;

  const AddressWidget({
    Key? key,
    required this.name,
    required this.phone,
    required this.address,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(15.r),
        border: Border.all(color: AppColors.mainColor, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Customer Name
          Row(
            children: [
              Assets.icons.profileIcon.svg(
                colorFilter: ColorFilter.mode(
                  AppColors.mainColor,
                  BlendMode.srcIn,
                ),
              ),
              SizedBox(width: 5.w),
              Text(name, style: Theme.of(context).textTheme.bodyMedium),
            ],
          ),
          SizedBox(height: 12.h),

          /// Phone Number
          Row(
            children: [
              Assets.icons.phoneIcon.svg(
                colorFilter: ColorFilter.mode(
                  AppColors.mainColor,
                  BlendMode.srcIn,
                ),
              ),
              SizedBox(width: 5.w),
              Text(phone, style: Theme.of(context).textTheme.bodyMedium),
            ],
          ),
          SizedBox(height: 12.h),

          /// Address
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Expanded(
                child: Row(
                  children: [
                    Assets.icons.location.svg(
                      colorFilter: ColorFilter.mode(
                        AppColors.mainColor,
                        BlendMode.srcIn,
                      ),
                    ),
                    SizedBox(width: 5.w),
                     Expanded(
                      child: Text(
                        address,
                        style: Theme.of(context).textTheme.bodyMedium,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                  ],
                ),
              ),
              TextButton(
                onPressed: () {
Navigator.pushNamed(context, AppRoutes.addressScreen);
                 },
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                ),
                child: Text(
                  LocaleKeys.change.tr()
                  ,
                  style: TextStyle(
                    color: AppColors.mainColor,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
