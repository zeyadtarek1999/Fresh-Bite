import 'dart:developer';
import 'package:freshBakes/app.dart';
import 'package:freshBakes/config/routes/app_routes.dart';
import 'package:freshBakes/core/services/alert_service.dart';
import 'package:freshBakes/features/addresses/domain/entities/user_address_entity.dart';
import 'package:freshBakes/features/addresses/presentation/widgets/custom_drop_down_for_edit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freshBakes/core/utils/app_colors.dart';
import 'package:freshBakes/features/addresses/presentation/manager/addresses_cubit.dart';
import 'package:freshBakes/generated/locale_keys.g.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../core/enum/alert_enum.dart';
import '../../../../shared_widgets/custom_drop_down/custom_drop_down_button.dart';
import '../../../../injection_container.dart';
import '../../../../shared_widgets/buttons/elevated_btn_widget.dart';
import '../../../../shared_widgets/custom_app_bar/custom_app_bar.dart';
import '../../../../shared_widgets/custom_text_form_field.dart';
import 'edit_address_map_screen.dart';

class EditAddressScreen extends StatefulWidget {
  const EditAddressScreen({Key? key}) : super(key: key);

  @override
  State<EditAddressScreen> createState() => _EditAddressScreenState();
}

class _EditAddressScreenState extends State<EditAddressScreen> {
  final _formKey = GlobalKey<FormState>();

  late UserAddressEntity address;

  String? validateDropdown(value, String dropdownType) {
    if (value == null || value.isEmpty) {
      return '${LocaleKeys.pleaseSelect.tr()} $dropdownType';
    }
    return null;
  }
@override
  void initState() {
  getIt<AddressesCubit>().fetchCities();
    super.initState();
  }


  @override
  Widget build(BuildContext context) {

    final cubit = context.read<AddressesCubit>();
     address = ModalRoute.of(context)!.settings.arguments as UserAddressEntity;

      cubit.addressController.text = address.fullAddress ?? "";
      cubit.floorController.text = address.floor ?? "";
      cubit.apartmentNumberController.text = address.apartmentNumber ?? "";


    return WillPopScope(
      onWillPop: () async {
        getIt<AddressesCubit>().loadAddresses();
        context.read<AddressesCubit>().resetFields();

        return true;
      },
      child: Scaffold(
        appBar: CustomAppBar(
          title: LocaleKeys.editAddress.tr(),
          onBackPressed: () async {
            await getIt<AddressesCubit>().loadAddresses();
            context.read<AddressesCubit>().resetFields();

            Navigator.pop(context);
          },
        ),
        body: BlocBuilder<AddressesCubit, AddressesState>(
          builder: (context, state) {
            return SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.all(16.w),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      DropdownTitle(title: LocaleKeys.selectGovernorate.tr()),
                      CustomDropDownForEdit(
                        hint: address.street?.area?.city?.name ?? "",
                        selectedValue: cubit.selectedGovernorateName,  // Initial value
                        items: cubit.citiesVariable.map((e) => e.name).toList(),
                        onChanged: (value) {
                          final selectedGovernorate = cubit.citiesVariable.firstWhere((city) => city.name == value);
                          cubit.selectedGovernorateName = selectedGovernorate.name;
                          cubit.selectedCityName = ""; // Reset city
                          cubit.selectedDistrictName = ""; // Reset district
                          cubit.updateGovernorate(selectedGovernorate.id.toString(), selectedGovernorate.name);
                          cubit.updateCity(null, null);
                          cubit.updateDistrict(null, null);
                        },
                        validator: (value) => validateDropdown(value, LocaleKeys.selectGovernorate.tr()),
                      ),
                      SizedBox(height: 10.h),

                      DropdownTitle(title: LocaleKeys.selectCity.tr()),
                      CustomDropDownForEdit(
                        hint: address.street?.area?.name ?? "",
                        selectedValue: cubit.selectedCityName,  // Initial value
                        items: cubit.areasVariable.map((e) => e.name).toList(),
                        onChanged: (value) {
                          final selectedCity = cubit.areasVariable.firstWhere((area) => area.name == value);
                          cubit.selectedCityName = selectedCity.name;
                          cubit.selectedDistrictName = ""; // Reset district
                          cubit.updateCity(selectedCity.id.toString(), selectedCity.name);
                          cubit.updateDistrict(null, null);
                        },
                        validator: (value) => validateDropdown(value, LocaleKeys.selectCity.tr()),
                      ),
                      SizedBox(height: 10.h),

                      DropdownTitle(title: LocaleKeys.selectDistrict.tr()),
                      CustomDropDownForEdit(
                        hint: address.street?.name ?? "",
                        selectedValue: cubit.selectedDistrictName,  // Initial value
                        items: cubit.streetsVariable.map((e) => e.name).toList(),
                        onChanged: (value) {
                          final selectedStreet = cubit.streetsVariable.firstWhere((street) => street.name == value);
                          cubit.selectedDistrictName = selectedStreet.name;
                          cubit.updateDistrict(selectedStreet.id.toString(), selectedStreet.name);
                        },
                        validator: (value) => validateDropdown(value, LocaleKeys.selectDistrict.tr()),
                      ),
                      SizedBox(height: 10.h),

                      DropdownTitle(title: LocaleKeys.addressHint.tr()),
                      CustomTextFormFieldWidget(
                        controller: cubit.addressController,
                        hint: LocaleKeys.addressHint.tr(),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return LocaleKeys.requiredAddress.tr();
                          }
                          return null;
                        },
                        fillColor: AppColors.stroke.withOpacity(0.1),
                        textColor: AppColors.mainTextColor,
                      ),
                      SizedBox(height: 10.h),

                      Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              DropdownTitle(title: LocaleKeys.floor.tr()),
                              SizedBox(
                                width: 95.w,
                                child: CustomTextFormFieldWidget(
                                  controller: cubit.floorController,
                                  hint: LocaleKeys.floor.tr(),
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return LocaleKeys.requiredFloor.tr();
                                    }
                                    return null;
                                  },
                                  fillColor: AppColors.stroke.withOpacity(0.1),
                                  textColor: AppColors.mainTextColor,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(width: 10.w),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              DropdownTitle(title: LocaleKeys.apartment.tr()),
                              SizedBox(
                                width: 95.w,
                                child: CustomTextFormFieldWidget(
                                  controller: cubit.apartmentNumberController,
                                  hint: LocaleKeys.apartment.tr(),
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return LocaleKeys.requiredApartment.tr();
                                    }
                                    return null;
                                  },
                                  fillColor: AppColors.stroke.withOpacity(0.1),
                                  textColor: AppColors.mainTextColor,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 17.h),

                      Text(
                        LocaleKeys.locationWarning.tr(),
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.mainTextColor,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                      SizedBox(height: 17.h),

                      CustomElevatedButtonWidget(
                        btnWidth: double.infinity,
                        btnHeight: 50.h,
                        textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.white,
                          fontWeight: FontWeight.w500,
                          fontSize: 16.sp,
                        ),
                        text: LocaleKeys.continu.tr(),
                        onPressed: () async {
                          final isValid = _formKey.currentState?.validate() ?? false;
                          final errors = <String>[];

                          if (!cubit.addressController.text.isNotEmpty ||
                              !cubit.floorController.text.isNotEmpty ||
                              !cubit.apartmentNumberController.text.isNotEmpty) {
                            errors.add(LocaleKeys.missingFields.tr());
                          }
                          if (cubit.selectedGovernorateId == null || cubit.selectedGovernorateId!.isEmpty) {
                            cubit.updateGovernorate(address.street?.area?.city?.id.toString() ?? "", address.street?.area?.city?.name ?? "");

                           }
                          if (cubit.selectedCityId == null || cubit.selectedCityId!.isEmpty) {
                            cubit.updateCity(address.street?.area?.id.toString() ?? "", address.street?.area?.name ?? "");
                           }
                          if (cubit.selectedDistrictId == null || cubit.selectedDistrictId!.isEmpty) {
                            cubit.updateDistrict(address.street?.id .toString()?? "" ?? "", address.street?.area?.name ?? "");

                          }

                          if (errors.isNotEmpty) {
                            getIt<AlertService>().showAlert(
                              context: context,
                              title: LocaleKeys.error.tr(),
                              subtitle: errors.join('\n'),
                              status: AlertStatus.error,
                            );
                          } else {
                            await context.read<AddressesCubit>().getCurrentLocation().then((value) {
                              return  Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => EditAddressMapScreen(
                                    addressId: address.id ?? 0,
                                    cityId: cubit.selectedGovernorateId != null
                                        ? int.parse(cubit.selectedGovernorateId!)
                                        : 0,
                                    areaId: cubit.selectedCityId != null
                                        ? int.parse(cubit.selectedCityId!)
                                        : 0,
                                    streetId: cubit.selectedDistrictId != null
                                        ? int.parse(cubit.selectedDistrictId!)
                                        : 0,
                                    fullAddress: cubit.addressController.text,
                                    buildingNumber: cubit.floorController.text,
                                    floor: cubit.floorController.text,
                                    apartmentNumber: cubit.apartmentNumberController.text,
                                    isDefault: address.isDefault == 1 ? true : false,
                                  ),
                                ),
                              );
                            },);


                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.mainColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30.r),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class DropdownTitle extends StatelessWidget {
  final String title;

  const DropdownTitle({Key? key, required this.title}) : super(key: key);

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
