import 'package:flutter/material.dart';
import 'package:freshBakes/config/routes/app_routes.dart';
import 'package:freshBakes/core/utils/app_colors.dart';
import 'package:freshBakes/features/addresses/presentation/manager/addresses_cubit.dart';
import 'package:freshBakes/features/home/presentation/manager/home_cubit.dart';
import 'package:freshBakes/gen/assets.gen.dart';
import 'package:freshBakes/generated/locale_keys.g.dart';
import 'package:freshBakes/injection_container.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:freshBakes/features/addresses/domain/entities/user_address_entity.dart';
import 'package:easy_localization/easy_localization.dart';

class AddNewAddressBottomSheet extends StatefulWidget {
  final List<UserAddressEntity> userAddresses;

  AddNewAddressBottomSheet({required this.userAddresses});

  @override
  State<AddNewAddressBottomSheet> createState() => _AddNewAddressBottomSheetState();
}

class _AddNewAddressBottomSheetState extends State<AddNewAddressBottomSheet> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 16.w, right: 16.w, top: 15.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              IconButton(
                icon: Icon(Icons.close),
                onPressed: () {
                  Navigator.pop(context);
                },
                padding: EdgeInsets.zero,
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.only(left: 16.w, right: 16.w),
          child: Text(
            LocaleKeys.chooseDeliveryAddress.tr(),
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w700,
              fontSize: 20.sp,
              color: AppColors.mainTextColor,
            ),
          ),
        ),
        SizedBox(height: 20.h),
        widget.userAddresses.isEmpty
            ? SizedBox.shrink()
            : Padding(
          padding: EdgeInsets.only(left: 16.w, right: 16.w),
          child: Text(
            LocaleKeys.savedAddresses.tr(),
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w500,
              fontSize: 16.sp,
              color: AppColors.mainTextColor,
            ),
          ),
        ),
        SizedBox(height: 10.h),
        widget.userAddresses.isEmpty
            ? SizedBox.shrink()
            : Expanded(
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: widget.userAddresses.length,
            itemBuilder: (context, index) {
              final sortedAddresses = List.from(widget.userAddresses);
              sortedAddresses.sort((a, b) => b.isDefault.compareTo(a.isDefault));
              final address = sortedAddresses[index];
              return Column(
                children: [
                  GestureDetector(
                    onTap: () {

                      if (address.isDefault == 0) {
                        getIt<AddressesCubit>()
                            .patchAddress(
                          addressId: address.id,
                          cityId: address.street.area.city.id,
                          areaId: address.street.area.id,
                          streetId: address.street.id,
                          fullAddress: address.fullAddress,
                          buildingNumber: address.buildingNumber,
                          floor: address.floor,
                          apartmentNumber: address.apartmentNumber ?? '',
                          lat: address.lat ?? 0.0, // Use lat directly if it's a double, default to 0.0 if null
                          long: address.long ?? 0.0, // Use long directly if it's a double, default to 0.0 if null

                          isDefault: true,
                          context: context,
                        )
                            .then((_) {});
                      }
                      Navigator.pop(context);
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                      ),
                      child: Row(
                        children: [
                          Assets.icons.locationOutline.svg(),
                          SizedBox(width: 10.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  address.fullAddress,
                                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 16.sp,
                                    color: AppColors.mainTextColor,
                                  ),
                                ),
                                Text(
                                  '${address.buildingNumber}, ${address.street.name}, ${address.street.area.city.name}',
                                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    fontWeight: FontWeight.w300,
                                    fontSize: 14.sp,
                                    color: AppColors.mainTextColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          address.isDefault == 1
                              ? Icon(
                            Icons.check_circle,
                            color: AppColors.mainColor,
                            size: 24.sp,
                          )
                              : SizedBox.shrink(),
                        ],
                      ),
                    ),
                  ),
                  if (index < widget.userAddresses.length - 1)
                    Divider(
                      color: AppColors.stroke,
                      thickness: 0.5,
                    ),
                  SizedBox(height: 10.h),
                ],
              );
            },
          ),
        ),
        SizedBox(height: 10.h),
        Padding(
          padding: EdgeInsets.only(left: 16.w, right: 16.w),
          child: GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, AppRoutes.addAddressScreen);
            },
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.stroke, width: 0.5),
                borderRadius: BorderRadius.circular(15.r),
              ),
              child: Row(
                children: [
                  Assets.icons.addLocation.svg(),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          LocaleKeys.newAddressDelivery.tr(),
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w300,
                            color: AppColors.mainTextColor,
                            fontSize: 16.sp,
                          ),
                        ),
                        Text(
                          LocaleKeys.chooseAddress.tr(),
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w300,
                            color: AppColors.mainTextColor,
                            fontSize: 16.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.arrow_forward_ios, size: 16.sp, color: AppColors.mainTextColor),
                ],
              ),
            ),
          ),
        ),
        SizedBox(height: 20.h)
      ],
    );
  }
}

class DropdownTitle extends StatelessWidget {
  final String title;

  const DropdownTitle({
    Key? key,
    required this.title,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 10.h),
      child: Text(
        title,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          fontSize: 16.sp,
          fontWeight: FontWeight.w300,
          color: AppColors.hintColor,
        ),
      ),
    );
  }
}
