import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:FreshBite/features/addresses/data/models/address_model.dart';
import 'package:FreshBite/features/addresses/domain/entities/user_address_entity.dart';
import 'package:FreshBite/features/home/presentation/manager/home_cubit.dart';
import 'package:FreshBite/gen/assets.gen.dart';
import 'package:FreshBite/generated/locale_keys.g.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:FreshBite/core/utils/app_colors.dart';
import 'package:FreshBite/injection_container.dart';

import '../manager/addresses_cubit.dart';
import '../widgets/add_new_address_bottom_sheet.dart';
import '../widgets/address_app_bar.dart';
import '../widgets/address_options_menu.dart';

class AddressScreen extends StatefulWidget {
  @override
  State<AddressScreen> createState() => _AddressScreenState();
}

class _AddressScreenState extends State<AddressScreen> with TickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    getIt<AddressesCubit>().loadAddresses();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AddressAppBar(
        title: LocaleKeys.registeredAddresses.tr(),
        onBackPressed: () => Navigator.pop(context),
        onAddPressed: () {
          showModalBottomSheet(
            backgroundColor: Colors.transparent,
            context: context,
            isScrollControlled: true,
            enableDrag: true,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
            ),
            builder: (context) {
              return AddNewAddressBottomSheet(
                userAddresses: getIt<HomeCubit>().userAddresses,
              );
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

            return ListView.builder(
              padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
              itemCount: addresses.length,
              itemBuilder: (BuildContext context, int index) {
                final UserAddressEntity address = addresses[index];
                final delay = index * 0.1;
                final animation = Tween<double>(begin: 0.0, end: 1.0).animate(
                  CurvedAnimation(
                    parent: _animationController,
                    curve: Interval(
                      delay.clamp(0.0, 0.8),
                      (delay + 0.2).clamp(0.0, 1.0),
                      curve: Curves.easeOut,
                    ),
                  ),
                );

                String fullAddress = "${address?.fullAddress}, "
                    "${address.street?.name}, "
                    "${LocaleKeys.building.tr()} ${address.buildingNumber}, "
                    "${LocaleKeys.floor.tr()} ${address.floor}, "
                    "${LocaleKeys.apartment.tr()} ${address.apartmentNumber}";

                return FadeTransition(
                  opacity: animation,
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0, 0.3),
                      end: Offset.zero,
                    ).animate(
                      CurvedAnimation(
                        parent: _animationController,
                        curve: Interval(
                          delay.clamp(0.0, 0.8),
                          (delay + 0.2).clamp(0.0, 1.0),
                          curve: Curves.easeOutCubic,
                        ),
                      ),
                    ),
                    child: _AddressCard(
                      address: address,
                      fullAddress: fullAddress,
                      index: index,
                    ),
                  ),
                );
              },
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
        padding: EdgeInsets.all(32.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Container(
              padding: EdgeInsets.all(24.w),
              decoration: BoxDecoration(
                color: AppColors.mainColor.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.location_off_rounded,
                color: AppColors.mainColor,
                size: 64.sp,
              ),
            ),
            SizedBox(height: 24.h),
            Text(
              LocaleKeys.noAddressesMessage.tr(),
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.mainTextColor,
                  ),
            ),
            SizedBox(height: 8.h),
            Text(
              LocaleKeys.noAddressesAvailable.tr(),
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w300,
                    color: AppColors.hintColor,
                  ),
            ),
            SizedBox(height: 32.h),
            ElevatedButton(
              onPressed: () {
                showModalBottomSheet(
                  backgroundColor: Colors.transparent,
                  context: context,
                  isScrollControlled: true,
                  enableDrag: true,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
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
                padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 16.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.r),
                ),
                elevation: 3,
                shadowColor: AppColors.mainColor.withOpacity(0.4),
              ),
              child: Text(
                LocaleKeys.addNewAddress.tr(),
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AddressCard extends StatelessWidget {
  final UserAddressEntity address;
  final String fullAddress;
  final int index;

  const _AddressCard({
    required this.address,
    required this.fullAddress,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    final isDefault = address.isDefault == 1;

    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: isDefault ? AppColors.mainColor : AppColors.stroke.withOpacity(0.2),
          width: isDefault ? 2 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            // Optionally handle tap to view/edit
          },
          borderRadius: BorderRadius.circular(16.r),
          child: Padding(
            padding: EdgeInsets.all(16.w),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Container(
                  padding: EdgeInsets.all(12.w),
                  decoration: BoxDecoration(
                    color: isDefault 
                        ? AppColors.mainColor.withOpacity(0.1)
                        : AppColors.stroke.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Assets.icons.locationOutline.svg(
                    colorFilter: ColorFilter.mode(
                      isDefault ? AppColors.mainColor : AppColors.stroke,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
                SizedBox(width: 16.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              address.fullAddress ?? '',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16.sp,
                                    color: AppColors.mainTextColor,
                                  ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      if (isDefault) ...[
                        SizedBox(height: 8.h),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                          decoration: BoxDecoration(
                            color: AppColors.mainColor.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.star_rounded,
                                size: 14.sp,
                                color: AppColors.mainColor,
                              ),
                              SizedBox(width: 4.w),
                              Text(
                                LocaleKeys.mainAddress.tr(),
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 11.sp,
                                      color: AppColors.mainColor,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ],
                      SizedBox(height: 8.h),
                      Text(
                        fullAddress,
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(
                              color: AppColors.hintColor,
                              fontWeight: FontWeight.w400,
                              fontSize: 13.sp,
                              height: 1.4,
                            ),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 8.w),
                AddressOptionsMenu(
                  address: address,
                  index: index,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
