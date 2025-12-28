import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:FreshBite/core/services/phone_service.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:FreshBite/core/utils/app_colors.dart';
import '../../../../core/services/url_launcher_service.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../generated/locale_keys.g.dart';
import '../../../../injection_container.dart';

class AddressAndDeliveryDetails extends StatelessWidget {
  final String address;
  final String? phoneNumber;
  final String? deliveryDetails;

  const AddressAndDeliveryDetails({
    Key? key,
    required this.address,
    this.phoneNumber,
    this.deliveryDetails,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Address row
        Padding(
          padding: const EdgeInsets.only(right: 6.0),

          child: Row(
            children: [
              Assets.icons.location.svg(),
              SizedBox(width: 8.w),
              Expanded(
                child: Text(
                  address,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w400,
                    fontSize: 14.sp,
                    color: AppColors.mainTextColor,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 12.h), // Space between address and phone

        // Delivery details and phone row
        Row(
          children: [
            // Delivery details
            deliveryDetails == null
                ? Row(
                              children: [
                Assets.icons.delivary.svg(),
                SizedBox(width: 8.w),
                Text(
                  LocaleKeys.deliveryNotAssignedYet.tr(),
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w400,
                    fontSize: 14.sp,
                    color: AppColors.mainTextColor,
                  ),
                ),
                              ],
                            )
                : Row(
              children: [
                 SizedBox(width: 8.w),
                Text(
                  deliveryDetails!,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w400,
                    fontSize: 14.sp,
                    color: AppColors.mainTextColor,
                  ),
                ),
                phoneNumber == null?  SizedBox.shrink() :   SizedBox(width: 10.w,),
                phoneNumber == null
                    ? SizedBox.shrink()
                    : Row(
                  children: [
                    Assets.icons.phoneIcon.svg(),
                    SizedBox(width: 8.w),
                    GestureDetector(
                      onTap: () {
                        getIt<UrlLauncherService>().launchPhoneCall(phoneNumber);
                      },
                      child: Text(
                        phoneNumber!,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w400,
                          fontSize: 14.sp,
                          color: AppColors.mainTextColor,
                          decoration: TextDecoration.underline,
                          decorationColor: AppColors.mainTextColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),

            // Phone number

          ],
        ),
      ],
    );
  }
}
