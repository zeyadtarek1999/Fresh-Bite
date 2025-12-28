import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:FreshBite/gen/assets.gen.dart';
import 'package:FreshBite/generated/locale_keys.g.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:FreshBite/injection_container.dart';
import 'package:FreshBite/features/home/presentation/manager/home_cubit.dart';
import 'package:FreshBite/features/addresses/presentation/manager/addresses_cubit.dart'; // Import AddressesCubit
import 'package:FreshBite/core/utils/app_colors.dart';
import 'package:skeletonizer/skeletonizer.dart';

class LocationHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.read<HomeCubit>().showNoAddressesBottomSheet(context);
      },
      child: BlocConsumer<AddressesCubit, AddressesState>(
        listener: (context, addressState) {
          if (addressState is AddressesLoaded || addressState is AddressesUpdated) {
            context.read<HomeCubit>().fetchUserAddresses(context);
          }
        },
        builder: (context, addressState) {
          return BlocBuilder<HomeCubit, HomeState>(
            builder: (context, homeState) {
              final homeCubit = context.read<HomeCubit>();
              final userAddresses = homeCubit.userAddresses;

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

              final primaryAddress = userAddresses.isEmpty
                  ? null
                  : userAddresses.firstWhere(
                      (address) => address.isDefault == 1,
                      orElse: () => userAddresses.first,
                    );

              return Row(
                children: [
                  Assets.icons.location.svg(),
                  SizedBox(width: 8.w),
                  primaryAddress == null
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
                            "${primaryAddress.street?.name ?? ''}, ${primaryAddress.buildingNumber ?? ''}, ${primaryAddress.floor ?? ''}, ${primaryAddress.apartmentNumber ?? ''}"
                                .replaceAll(RegExp(r',\s*,+'), ',')
                                .replaceAll(RegExp(r'^,\s*|,\s*$'), ''),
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
