import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freshBakes/gen/assets.gen.dart';
import 'package:freshBakes/generated/locale_keys.g.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:freshBakes/injection_container.dart';
import 'package:freshBakes/features/home/presentation/manager/home_cubit.dart';
import 'package:freshBakes/features/addresses/presentation/manager/addresses_cubit.dart'; // Import AddressesCubit
import 'package:freshBakes/core/utils/app_colors.dart';
import 'package:skeletonizer/skeletonizer.dart';

class LocationHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        getIt<HomeCubit>().showNoAddressesBottomSheet(context);
      },
      child: BlocBuilder<HomeCubit, HomeState>(  // HomeCubit to manage HomeState
        builder: (context, homeState) {
          // Listen for address loading state using AddressesCubit
          return BlocBuilder<AddressesCubit, AddressesState>(  // AddressesCubit to manage Address loading state
            builder: (context, addressState) {
              // Show loading skeleton when either home or address is loading
              if (homeState is HomeLoading || addressState is AddressesLoading) {
                return Row(
                  children: [
                    Assets.icons.location.svg(),
                    SizedBox(width: 8.w),
                    Expanded(
                      child: Skeletonizer(
                        enabled: true,
                        effect: ShimmerEffect(),
                        child: Container(
                          height: 20.h,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade300,
                            borderRadius: BorderRadius.circular(20.r),
                          ),
                        ),
                      ),
                    ),
                    Icon(Icons.keyboard_arrow_down, color: AppColors.mainTextColor, size: 20.w),
                  ],
                );
              }

              // When loading is complete, show address or "select address"
              return Row(
                children: [
                  Assets.icons.location.svg(),
                  SizedBox(width: 8.w),
                  getIt<HomeCubit>().userAddresses.isEmpty
                      ? Expanded(
                    child: Text(
                      LocaleKeys.selectAddress.tr(),
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontSize: 14.sp,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  )
                      : Expanded(
                    child: Text(
                      getIt<HomeCubit>().userAddresses
                          .firstWhere((address) => address.isDefault == 1, orElse: () => getIt<HomeCubit>().userAddresses.first)
                          .let((address) =>
                      "${address.street?.name}, ${address.buildingNumber}, ${address.floor}, ${address.apartmentNumber}"),
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontSize: 14.sp,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Icon(Icons.keyboard_arrow_down, color: AppColors.mainTextColor, size: 20.w),
                ],
              );
            },
          );
        },
      ),
    );
  }
}

extension Let<T> on T {
  R let<R>(R Function(T it) block) => block(this);
}
