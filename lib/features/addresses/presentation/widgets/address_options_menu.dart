import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:FreshBite/core/utils/app_colors.dart';
import 'package:FreshBite/features/addresses/domain/entities/user_address_entity.dart';
import 'package:FreshBite/features/addresses/presentation/manager/addresses_cubit.dart';
import 'package:FreshBite/generated/locale_keys.g.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:easy_localization/easy_localization.dart';
import '../widgets/edit_address_bottom_sheet.dart';
import 'package:FreshBite/config/routes/app_routes.dart';

class AddressOptionsMenu extends StatelessWidget {
  final UserAddressEntity address;
  final int index;

  const AddressOptionsMenu({
    Key? key,
    required this.address,
    required this.index,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      icon: Icon(Icons.more_vert, color: AppColors.stroke),
      onSelected: (value) {
        if (value == 'edit') {
          _navigateToEditAddressScreen(context);
        } else if (value == 'set_primary') {
          _setPrimaryAddress(context);
        } else if (value == 'delete') {
          _deleteAddress(context);
        }
      },
      itemBuilder: (BuildContext context) => [
        if (address.isDefault == 0)
          PopupMenuItem<String>(
            value: 'set_primary',
            child: Text(
              LocaleKeys.setPrimary.tr(),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w300,
                fontSize: 12.sp,
                color: AppColors.mainTextColor,
              ),
            ),
          ),
        PopupMenuItem<String>(
          value: 'edit',
          child: Text(
            LocaleKeys.edit.tr(),
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w300,
              fontSize: 12.sp,
              color: AppColors.mainTextColor,
            ),
          ),
        ),
        PopupMenuItem<String>(
          value: 'delete',
          child: Text(
            LocaleKeys.delete.tr(),
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w300,
              fontSize: 12.sp,
              color: AppColors.red,
            ),
          ),
        ),
      ],
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
        side: BorderSide(color: AppColors.hintColor),
      ),
      color: Colors.white,
      elevation: 0,
    );
  }

  void _navigateToEditAddressScreen(BuildContext context) {
    Navigator.pushNamed(
      context,
      AppRoutes.editAddressScreen,
      arguments: address,
    );
  }

  void _setPrimaryAddress(BuildContext context) {
    context.read<AddressesCubit>().patchAddress(
      addressId: address.id ?? 0,
      cityId: address.street?.area?.city?.id ?? 0,
      areaId: address.street?.area?.id ?? 0,
      streetId: address.street?.id ?? 0,
      fullAddress: address.fullAddress ?? '',
      buildingNumber: address.buildingNumber ?? '',
      floor: address.floor ?? '',
      apartmentNumber: address.apartmentNumber ?? '',
      lat: double.tryParse(address.lat?.toString() ?? '') ?? 0.0,
      long: double.tryParse(address.long?.toString() ?? '') ?? 0.0,
      isDefault: true,
      context: context,
    );
  }

  void _deleteAddress(BuildContext context) {
    context.read<AddressesCubit>().deleteAddress(address.id ?? 0);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(LocaleKeys.addressDeleted.tr())),
    );
  }
}
