import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:FreshBite/config/routes/app_routes.dart';
import 'package:FreshBite/core/enum/alert_enum.dart';
import 'package:FreshBite/features/addresses/presentation/manager/addresses_cubit.dart';
import 'package:FreshBite/gen/assets.gen.dart';
import 'package:FreshBite/generated/locale_keys.g.dart';
import 'package:FreshBite/shared_widgets/custom_drop_down/custom_drop_down_button.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../injection_container.dart';
import '../../../../shared_widgets/buttons/elevated_btn_widget.dart';
import '../../../../shared_widgets/custom_app_bar/custom_app_bar.dart';
import '../../../../shared_widgets/custom_text_form_field.dart';
import '../../../../core/services/alert_service.dart';

class AddAddressScreen extends StatefulWidget {
  const AddAddressScreen({super.key});

  @override
  State<AddAddressScreen> createState() => _AddAddressScreenState();
}

class _AddAddressScreenState extends State<AddAddressScreen> {
  final _formKey = GlobalKey<FormState>();

  String? validateDropdown(value, String dropdownType) {
    if (value == null || value.isEmpty) {
      return '${LocaleKeys.pleaseSelect.tr()} $dropdownType';
    }
    return null;
  }

  @override
  void initState() {
    getIt<AddressesCubit>().fetchCities();
    getIt<AddressesCubit>().loadAddresses();
    getIt<AddressesCubit>().resetFields();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        getIt<AddressesCubit>().loadAddresses();
        context.read<AddressesCubit>().resetFields();

        return true;
      },
      child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: CustomAppBar(
          title: LocaleKeys.deliveryAddress.tr(),
          onBackPressed: () async {
            await getIt<AddressesCubit>().loadAddresses();
            context.read<AddressesCubit>().resetFields();
            Navigator.pop(context);
          },
        ),
        body: BlocBuilder<AddressesCubit, AddressesState>(
          builder: (context, state) {
            final cubit = context.read<AddressesCubit>();

            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: EdgeInsets.all(20.w),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      // Header section
                      Container(
                        padding: EdgeInsets.all(16.w),
                        decoration: BoxDecoration(
                          color: AppColors.mainColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.info_outline_rounded,
                              color: AppColors.mainColor,
                              size: 24.sp,
                            ),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: Text(
                                LocaleKeys.locationWarning.tr(),
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: AppColors.secondColor,
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 24.h),

                      // Form fields
                      _FormSection(
                        title: LocaleKeys.selectGovernorate.tr(),
                        child: CustomDropdownButton(
                          hint: LocaleKeys.selectGovernorate.tr(),
                          selectedValue: cubit.selectedGovernorateName,
                          items: cubit.citiesVariable.map((e) => e.name).toList(),
                          onChanged: (value) {
                            final selectedGovernorate = cubit.citiesVariable.firstWhere((city) => city.name == value);
                            cubit.updateGovernorate(selectedGovernorate.id.toString(), selectedGovernorate.name);
                            cubit.updateCity(null, null);
                            cubit.updateDistrict(null, null);
                          },
                          validator: (value) => validateDropdown(value, LocaleKeys.selectGovernorate.tr()),
                        ),
                      ),

                      SizedBox(height: 20.h),

                      _FormSection(
                        title: LocaleKeys.selectCity.tr(),
                        child: CustomDropdownButton(
                          hint: LocaleKeys.selectCity.tr(),
                          selectedValue: cubit.selectedCityName,
                          items: cubit.areasVariable.map((e) => e.name).toList(),
                          onChanged: (value) {
                            final selectedCity = cubit.areasVariable.firstWhere((area) => area.name == value);
                            cubit.updateCity(selectedCity.id.toString(), selectedCity.name);
                          },
                          validator: (value) => validateDropdown(value, LocaleKeys.selectCity.tr()),
                        ),
                      ),

                      SizedBox(height: 20.h),

                      _FormSection(
                        title: LocaleKeys.selectDistrict.tr(),
                        child: CustomDropdownButton(
                          hint: LocaleKeys.selectDistrict.tr(),
                          selectedValue: cubit.selectedDistrictName,
                          items: cubit.streetsVariable.map((e) => e.name).toList(),
                          onChanged: (value) {
                            final selectedStreet = cubit.streetsVariable.firstWhere((street) => street.name == value);
                            cubit.updateDistrict(selectedStreet.id.toString(), selectedStreet.name);
                          },
                          validator: (value) => validateDropdown(value, LocaleKeys.selectDistrict.tr()),
                        ),
                      ),

                      SizedBox(height: 20.h),

                      _FormSection(
                        title: LocaleKeys.addressHint.tr(),
                        child: CustomTextFormFieldWidget(
                          controller: cubit.addressController,
                          hint: LocaleKeys.addressHint.tr(),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return LocaleKeys.requiredAddress.tr();
                            }
                            return null;
                          },
                          prefixIcon: Padding(
                            padding: EdgeInsets.all(12.w),
                            child: Assets.icons.locationOutline.svg(
                              colorFilter: ColorFilter.mode(AppColors.hintColor, BlendMode.srcIn),
                            ),
                          ),
                          fillColor: AppColors.white,
                          textColor: AppColors.mainTextColor,
                        ),
                      ),

                      SizedBox(height: 20.h),

                      // Floor and Apartment Row
                      Row(
                        children: [
                          Expanded(
                            child: _FormSection(
                              title: LocaleKeys.floor.tr(),
                              child: CustomTextFormFieldWidget(
                                controller: cubit.floorController,
                                hint: LocaleKeys.floor.tr(),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return LocaleKeys.requiredFloor.tr();
                                  }
                                  return null;
                                },
                                fillColor: AppColors.white,
                                textColor: AppColors.mainTextColor,
                              ),
                            ),
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: _FormSection(
                              title: LocaleKeys.apartment.tr(),
                              child: CustomTextFormFieldWidget(
                                controller: cubit.apartmentNumberController,
                                hint: LocaleKeys.apartment.tr(),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return LocaleKeys.requiredApartment.tr();
                                  }
                                  return null;
                                },
                                fillColor: AppColors.white,
                                textColor: AppColors.mainTextColor,
                              ),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 32.h),

                      // Continue Button
                      CustomElevatedButtonWidget(
                        btnWidth: double.infinity,
                        btnHeight: 56.h,
                        textStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppColors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 16.sp,
                        ),
                        text: LocaleKeys.continu.tr(),
                        onPressed: () {
                          final isValid = _formKey.currentState?.validate() ?? false;
                          final errors = <String>[];

                          if (!cubit.addressController.text.isNotEmpty ||
                              !cubit.floorController.text.isNotEmpty ||
                              !cubit.apartmentNumberController.text.isNotEmpty) {
                            errors.add(LocaleKeys.missingFields.tr());
                          }
                          if (cubit.selectedGovernorateId == null || cubit.selectedGovernorateId!.isEmpty) {
                            errors.add(LocaleKeys.requiredGovernorate.tr());
                          }
                          if (cubit.selectedCityId == null || cubit.selectedCityId!.isEmpty) {
                            errors.add(LocaleKeys.requiredCity.tr());
                          }
                          if (cubit.selectedDistrictId == null || cubit.selectedDistrictId!.isEmpty) {
                            errors.add(LocaleKeys.requiredDistrict.tr());
                          }

                          if (errors.isNotEmpty) {
                            getIt<AlertService>().showAlert(
                              context: context,
                              title: LocaleKeys.error.tr(),
                              subtitle: errors.join('\n'),
                              status: AlertStatus.error,
                            );
                          } else {
                            log('Form is valid');
                            Navigator.pushNamed(context, AppRoutes.addressMapScreen);
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.mainColor,
                          elevation: 2,
                          shadowColor: AppColors.mainColor.withOpacity(0.3),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16.r),
                          ),
                        ),
                      ),
                      SizedBox(height: 20.h),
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
          fontSize: 14.sp,
          fontWeight: FontWeight.w500,
          color: AppColors.mainTextColor,
        ),
      ),
    );
  }
}

class _FormSection extends StatelessWidget {
  final String title;
  final Widget child;

  const _FormSection({
    required this.title,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.mainTextColor,
          ),
        ),
        SizedBox(height: 10.h),
        child,
      ],
    );
  }
}
