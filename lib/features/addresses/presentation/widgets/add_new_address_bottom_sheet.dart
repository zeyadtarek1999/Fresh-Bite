import 'package:flutter/material.dart';
import 'package:FreshBite/config/routes/app_routes.dart';
import 'package:FreshBite/core/utils/app_colors.dart';
import 'package:FreshBite/features/addresses/presentation/manager/addresses_cubit.dart';
import 'package:FreshBite/features/home/presentation/manager/home_cubit.dart';
import 'package:FreshBite/gen/assets.gen.dart';
import 'package:FreshBite/generated/locale_keys.g.dart';
import 'package:FreshBite/injection_container.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:FreshBite/features/addresses/domain/entities/user_address_entity.dart';
import 'package:easy_localization/easy_localization.dart';

class AddNewAddressBottomSheet extends StatefulWidget {
  final List<UserAddressEntity> userAddresses;

  const AddNewAddressBottomSheet({super.key, required this.userAddresses});

  @override
  State<AddNewAddressBottomSheet> createState() => _AddNewAddressBottomSheetState();
}

class _AddNewAddressBottomSheetState extends State<AddNewAddressBottomSheet> {
  @override
  void initState() {
    super.initState();
    final cubit = getIt<AddressesCubit>();
    
    if (cubit.addressesVariable.isEmpty && widget.userAddresses.isNotEmpty) {
      cubit.addressesVariable = List.from(widget.userAddresses);
      cubit.emit(AddressesLoaded(addresses: cubit.addressesVariable));
    }
    
    WidgetsBinding.instance.addPostFrameCallback((_) {
      cubit.loadAddresses();
    });
  }

  @override
  Widget build(BuildContext context) {

    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.85,
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Center(
            child: Container(
              margin: EdgeInsets.only(top: 12.h, bottom: 8.h),
              width: 40.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: AppColors.stroke.withOpacity(0.3),
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
          ),
          
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    LocaleKeys.chooseDeliveryAddress.tr(),
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      fontSize: 22.sp,
                      color: AppColors.mainTextColor,
                    ),
                  ),
                ),
                IconButton(
                  icon: Container(
                    padding: EdgeInsets.all(8.w),
                    decoration: BoxDecoration(
                      color: AppColors.stroke.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.close_rounded,
                      size: 20.sp,
                      color: AppColors.mainTextColor,
                    ),
                  ),
                  onPressed: () => Navigator.pop(context),
                  padding: EdgeInsets.zero,
                ),
              ],
            ),
          ),
          
          Expanded(
            child: BlocConsumer<AddressesCubit, AddressesState>(
              listener: (context, state) {
                if (state is AddressesUpdated && context.mounted) {
                  getIt<HomeCubit>().fetchUserAddresses(context);
                }
              },
              builder: (context, state) {
                final cubit = getIt<AddressesCubit>();
                final addresses = cubit.addressesVariable.isNotEmpty 
                    ? cubit.addressesVariable 
                    : widget.userAddresses;
                final isLoading = state is AddressesLoading;
                final loadingAddressId = cubit.loadingAddressId;
                
                if (isLoading && addresses.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 60.h),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CircularProgressIndicator(
                            color: AppColors.mainColor,
                          ),
                          SizedBox(height: 16.h),
                          Text(
                            LocaleKeys.loading.tr(),
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppColors.hintColor,
                              fontSize: 14.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }
                
                return SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (addresses.isNotEmpty) ...[
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20.w),
                          child: Text(
                            LocaleKeys.savedAddresses.tr(),
                            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontWeight: FontWeight.w600,
                              fontSize: 16.sp,
                              color: AppColors.mainTextColor,
                            ),
                          ),
                        ),
                        SizedBox(height: 16.h),
                      ],
                      
                      if (addresses.isNotEmpty)
                        ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          padding: EdgeInsets.symmetric(horizontal: 20.w),
                          itemCount: addresses.length,
                          itemBuilder: (context, index) {
                            final sortedAddresses = List.from(addresses);
                            sortedAddresses.sort((a, b) => (b.isDefault ?? 0).compareTo(a.isDefault ?? 0));
                            final address = sortedAddresses[index];
                            final isDefault = address.isDefault == 1;
                            final isCurrentLoading = isLoading && loadingAddressId == address.id;
                            
                            return _AddressItemCard(
                              address: address,
                              isDefault: isDefault,
                              isLoading: isCurrentLoading,
                              onTap: () async {
                                if (isCurrentLoading || isLoading) return;
                                
                                final navigator = Navigator.of(context);
                                
                                if (!isDefault) {
                                  await getIt<AddressesCubit>().patchAddress(
                                    addressId: address.id,
                                    cityId: address.street!.area!.city!.id,
                                    areaId: address.street!.area!.id,
                                    streetId: address.street!.id,
                                    fullAddress: address.fullAddress ?? '',
                                    buildingNumber: address.buildingNumber ?? '',
                                    floor: address.floor ?? '',
                                    apartmentNumber: address.apartmentNumber ?? '',
                                    lat: address.lat ?? 0.0,
                                    long: address.long ?? 0.0,
                                    isDefault: true,
                                    context: context,
                                  );
                                } else {
                                  if (navigator.canPop()) {
                                    navigator.pop();
                                  }
                                }
                              },
                            );
                          },
                        ),
                      
                      if (addresses.isEmpty && !isLoading)
                        Padding(
                          padding: EdgeInsets.all(40.h),
                          child: Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.location_off_rounded,
                                  size: 64.sp,
                                  color: AppColors.stroke,
                                ),
                                SizedBox(height: 16.h),
                                Text(
                                  LocaleKeys.noAddressesAvailable.tr(),
                                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                    color: AppColors.hintColor,
                                    fontSize: 16.sp,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                        ),
                      
                      if (addresses.isNotEmpty) SizedBox(height: 16.h),
                    ],
                  ),
                );
              },
            ),
          ),
          
          Container(
            padding: EdgeInsets.fromLTRB(
              20.w,
              12.h,
              20.w,
              MediaQuery.of(context).padding.bottom + 12.h,
            ),
            decoration: BoxDecoration(
              color: AppColors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: Offset(0, -2),
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, AppRoutes.addAddressScreen);
                },
                borderRadius: BorderRadius.circular(16.r),
                child: Container(
                  padding: EdgeInsets.all(16.w),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: AppColors.mainColor,
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(10.w),
                        decoration: BoxDecoration(
                          color: AppColors.mainColor.withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Assets.icons.addLocation.svg(
                          colorFilter: ColorFilter.mode(
                            AppColors.mainColor,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                      SizedBox(width: 16.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              LocaleKeys.newAddressDelivery.tr(),
                              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: AppColors.mainColor,
                                fontSize: 16.sp,
                              ),
                            ),
                            SizedBox(height: 4.h),
                            Text(
                              LocaleKeys.chooseAddress.tr(),
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w400,
                                color: AppColors.hintColor,
                                fontSize: 13.sp,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        Icons.arrow_forward_ios_rounded,
                        size: 18.sp,
                        color: AppColors.mainColor,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AddressItemCard extends StatelessWidget {
  final UserAddressEntity address;
  final bool isDefault;
  final bool isLoading;
  final VoidCallback onTap;

  const _AddressItemCard({
    required this.address,
    required this.isDefault,
    this.isLoading = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      decoration: BoxDecoration(
        color: isDefault
            ? AppColors.mainColor.withOpacity(0.05)
            : AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: isDefault
              ? AppColors.mainColor.withOpacity(0.3)
              : AppColors.stroke.withOpacity(0.2),
          width: isDefault ? 1.5 : 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isLoading ? null : onTap,
          borderRadius: BorderRadius.circular(12.r),
          child: Opacity(
            opacity: isLoading ? 0.6 : 1.0,
            child: Padding(
              padding: EdgeInsets.all(16.w),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.all(10.w),
                    decoration: BoxDecoration(
                      color: isLoading
                          ? AppColors.mainColor.withOpacity(0.1)
                          : isDefault
                              ? AppColors.mainColor.withOpacity(0.15)
                              : AppColors.stroke.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: isLoading
                        ? SizedBox(
                            width: 20.w,
                            height: 20.w,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(AppColors.mainColor),
                            ),
                          )
                        : Assets.icons.locationOutline.svg(
                            colorFilter: ColorFilter.mode(
                              isDefault ? AppColors.mainColor : AppColors.stroke,
                              BlendMode.srcIn,
                            ),
                          ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                address.fullAddress ?? '',
                                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 15.sp,
                                  color: isLoading 
                                      ? AppColors.mainColor
                                      : AppColors.mainTextColor,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            if (isDefault && !isLoading)
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                                decoration: BoxDecoration(
                                  color: AppColors.mainColor,
                                  borderRadius: BorderRadius.circular(6.r),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.star_rounded,
                                      size: 12.sp,
                                      color: AppColors.white,
                                    ),
                                    SizedBox(width: 4.w),
                                    Text(
                                      LocaleKeys.mainAddress.tr(),
                                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 10.sp,
                                        color: AppColors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            if (isLoading)
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                                decoration: BoxDecoration(
                                  color: AppColors.mainColor.withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(6.r),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    SizedBox(
                                      width: 12.w,
                                      height: 12.w,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 1.5,
                                        valueColor: AlwaysStoppedAnimation<Color>(AppColors.mainColor),
                                      ),
                                    ),
                                    SizedBox(width: 6.w),
                                    Text(
                                      LocaleKeys.updating.tr(),
                                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 10.sp,
                                        color: AppColors.mainColor,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                          ],
                        ),
                        SizedBox(height: 6.h),
                        Text(
                          '${address.buildingNumber ?? ''}, ${address.street?.name ?? ''}, ${address.street?.area?.city?.name ?? ''}',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w400,
                            fontSize: 13.sp,
                            color: AppColors.hintColor,
                            height: 1.3,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  if (isLoading)
                    SizedBox(
                      width: 24.w,
                      height: 24.w,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(AppColors.mainColor),
                      ),
                    )
                  else if (!isDefault)
                    Icon(
                      Icons.radio_button_unchecked,
                      size: 20.sp,
                      color: AppColors.stroke,
                    )
                  else
                    Icon(
                      Icons.check_circle_rounded,
                      color: AppColors.mainColor,
                      size: 24.sp,
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
