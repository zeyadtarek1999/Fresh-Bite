import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freshBakes/features/addresses/data/models/address_model.dart';
import 'package:freshBakes/features/addresses/domain/entities/user_address_entity.dart';
import 'package:freshBakes/features/home/presentation/manager/home_cubit.dart';
import 'package:freshBakes/gen/assets.gen.dart';
import 'package:freshBakes/generated/locale_keys.g.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:freshBakes/core/utils/app_colors.dart';
import 'package:freshBakes/injection_container.dart';

import '../manager/addresses_cubit.dart';
import '../widgets/add_new_address_bottom_sheet.dart';
import '../widgets/address_app_bar.dart';
import '../widgets/address_options_menu.dart';

class AddressScreen extends StatefulWidget {
  @override
  State<AddressScreen> createState() => _AddressScreenState();
}

class _AddressScreenState extends State<AddressScreen> {
  @override
  void initState() {
    getIt<AddressesCubit>().loadAddresses();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AddressAppBar(
        title: LocaleKeys.registeredAddresses.tr(),
        onBackPressed: () => Navigator.pop(context),
        onAddPressed: () {
           showModalBottomSheet(
            backgroundColor: AppColors.white,
            context: context,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
            ),
            builder: (context) {
              return AddNewAddressBottomSheet(
                  userAddresses: getIt<HomeCubit>().userAddresses);
            },
          );
        },
      ),
      body: BlocBuilder<AddressesCubit, AddressesState>(
        builder: (BuildContext context, AddressesState state) {

          if (state is AddressesLoading) {
            return Center(
                child: CircularProgressIndicator(color: AppColors.mainColor));
          } else if (state is AddressesLoaded) {
            final List<UserAddressEntity> addresses =
                context.read<AddressesCubit>().addressesVariable;

            addresses.sort((a, b) => b.isDefault!.compareTo(a.isDefault??0));

            if (addresses.isEmpty) {
              return _emptyStateWidget(context);
            }

            return ListView.separated(
              padding: EdgeInsets.symmetric(vertical: 10.h),
              itemCount: addresses.length,
              itemBuilder: (BuildContext context, int index) {
                final UserAddressEntity address = addresses[index];
                String fullAddress = "${ address?.fullAddress}, "
                    "${address. street?.name}, "
                    "${LocaleKeys.building.tr()} ${ address.buildingNumber}, "
                    "${LocaleKeys.floor.tr()} ${ address.floor}, "
                    "${LocaleKeys.apartment.tr()} ${ address.apartmentNumber}";

                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      Assets.icons.locationOutline.svg(), // Location icon
                      SizedBox(width: 12.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              address.isDefault == 1
                                  ? '${address.fullAddress} (${LocaleKeys.mainAddress.tr()})'
                                  : address.fullAddress??'',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 16.sp,
                                  ),
                            ),
                            SizedBox(height: 7.h),
                            Text(
                                fullAddress,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                    color: AppColors.mainTextColor,
                                    fontWeight: FontWeight.w300,
                                    fontSize: 14.sp,
                                  ),
                            ),
                          ],
                        ),
                      ),
                      AddressOptionsMenu(
                        address: address,
                        index: index,
                      ),
                    ],
                  ),
                );
              },
              separatorBuilder: (BuildContext context, int index) => Divider(
                color: AppColors.stroke,
                thickness: 0.5,
                height: 30.h,
                indent: 16.w,
                endIndent: 16.w,
              ),
            );
          }  else {
            return Center(
                child: Text(LocaleKeys.noAddressesAvailable.tr())
            ); // Empty state
          }
        },
      ),
    );
  }

  Widget _emptyStateWidget(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Icon(
              Icons.location_on,
              color: AppColors.mainColor,
              size: 100.sp,
            ),
            SizedBox(height: 16.h),
            Text(
              LocaleKeys.noAddressesMessage.tr(),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColors.mainTextColor,
                  ),
            ),
            SizedBox(height: 16.h),
            ElevatedButton(
              onPressed: () {
                 showModalBottomSheet(
                  backgroundColor: AppColors.white,
                  context: context,
                  shape: RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(16.r)),
                  ),
                  builder: (context) {
                    return AddNewAddressBottomSheet(
                      userAddresses: getIt<HomeCubit>().userAddresses,
                    );
                  },
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.mainColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30.r),
                ),
              ),
              child: Text(
                LocaleKeys.addNewAddress.tr(),
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
