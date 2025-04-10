import 'package:flutter/material.dart';
import 'package:freshBakes/features/addresses/domain/entities/user_address_entity.dart';
import 'package:freshBakes/features/addresses/presentation/manager/addresses_cubit.dart';
import 'package:freshBakes/injection_container.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/utils/app_colors.dart';

class EditAddressBottomSheet extends StatefulWidget {
  final UserAddressEntity address;

  EditAddressBottomSheet({required this.address});

  @override
  _EditAddressBottomSheetState createState() => _EditAddressBottomSheetState();
}

class _EditAddressBottomSheetState extends State<EditAddressBottomSheet> {
  TextEditingController addressController = TextEditingController();
  TextEditingController buildingNumberController = TextEditingController();
  TextEditingController floorController = TextEditingController();
  TextEditingController apartmentNumberController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Initialize the controllers with the current address data
    addressController.text = widget.address.fullAddress!;
    buildingNumberController.text = widget.address.buildingNumber!;
    floorController.text = widget.address.floor!;
    apartmentNumberController.text = widget.address.apartmentNumber!;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Close button at the top
          Align(
            alignment: Alignment.topRight,
            child: IconButton(
              icon: Icon(Icons.close, color: AppColors.mainTextColor),
              onPressed: () => Navigator.pop(context), // Close the bottom sheet
            ),
          ),
          SizedBox(height: 10.h),

          // Title
          Text('Edit Address', style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold)),

          SizedBox(height: 20.h),

          // Full Address field
          TextFormField(
            controller: addressController,
            decoration: InputDecoration(
              labelText: 'Full Address',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r)),
            ),
          ),
          SizedBox(height: 16.h),

          // Building Number field
          TextFormField(
            controller: buildingNumberController,
            decoration: InputDecoration(
              labelText: 'Building Number',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r)),
            ),
          ),
          SizedBox(height: 16.h),

          // Floor field
          TextFormField(
            controller: floorController,
            decoration: InputDecoration(
              labelText: 'Floor',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r)),
            ),
          ),
          SizedBox(height: 16.h),

          // Apartment Number field
          TextFormField(
            controller: apartmentNumberController,
            decoration: InputDecoration(
              labelText: 'Apartment Number',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r)),
            ),
          ),
          SizedBox(height: 30.h),

          // Save button
          ElevatedButton(
            onPressed: () {
              final updatedAddress = widget.address.copyWith(
                fullAddress: addressController.text,
                buildingNumber: buildingNumberController.text,
                floor: floorController.text,
                apartmentNumber: apartmentNumberController.text,
              );
              getIt<AddressesCubit>().patchAddress(
                addressId: widget.address.id ?? 0,
                // Handle nullable address.id
                cityId: widget.address.street?.area?.city?.id ?? 0,
                // Handle nullable city.id
                areaId: widget.address.street?.area?.id ?? 0,
                // Handle nullable area.id
                streetId: widget.address.street?.id ?? 0,
                // Handle nullable street.id
                fullAddress: updatedAddress.fullAddress ?? '',
                // Handle nullable fullAddress
                buildingNumber: updatedAddress.buildingNumber ?? '',
                // Handle nullable buildingNumber
                floor: updatedAddress.floor ?? '',
                // Handle nullable floor
                apartmentNumber: updatedAddress.apartmentNumber ?? '',
                // Handle nullable apartmentNumber
                lat: double.tryParse(widget.address.lat?.toString() ?? '') ?? 0.0, // Ensure lat is parsed as String
                long: double.tryParse(widget.address.long?.toString() ?? '') ?? 0.0, // Ensure long is parsed as String

                // Handle nullable long
                isDefault: widget.address.isDefault == 1,
                // Check if isDefault is 1
                context: context,
              );      Navigator.pop(context);

            },
      child: Text('Save Changes'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.mainColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30.r),
              ),
              padding: EdgeInsets.symmetric(vertical: 14.h),
            ),
          ),
        ],
      ),
    );
  }
}
