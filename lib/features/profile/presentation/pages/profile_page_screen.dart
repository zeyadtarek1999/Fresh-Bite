import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freshBakes/shared_widgets/custom_app_bar/custom_app_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:freshBakes/features/profile/presentation/manager/profile_cubit.dart';
import 'package:freshBakes/features/profile/presentation/widgets/input_title_profile.dart';
import 'package:freshBakes/features/profile/presentation/widgets/profile_header.dart';
import 'package:freshBakes/shared_widgets/custom_text_form_field.dart';
import 'package:freshBakes/shared_widgets/buttons/elevated_btn_widget.dart';
import 'package:freshBakes/core/utils/app_colors.dart';
import 'package:freshBakes/injection_container.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:freshBakes/generated/locale_keys.g.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  @override
  void initState() {
    getIt<ProfileCubit>().loadProfile();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = getIt<ProfileCubit>();

    return Scaffold(   appBar: CustomAppBar(
      title: LocaleKeys.profile.tr(),
      onBackPressed: () => Navigator.pop(context),
    ),
      body: SafeArea(
        child: BlocBuilder<ProfileCubit, ProfileState>(
          builder: (context, state) {
            if (state is ProfileLoading) {
              return Center(child: CircularProgressIndicator(color: AppColors.mainColor));
            }

            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                   // ProfileHeader(
                  //   name: cubit.nameController.text.isNotEmpty
                  //       ? cubit.nameController.text
                  //       : LocaleKeys.profile.tr(),
                  //   imageUrl: "https://picsum.photos/200/300",
                  // ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 20.h),
                        InputTitle(title: LocaleKeys.name.tr(), topPadding: false),
                        CustomTextFormFieldWidget(
                          validator: (String? value) {},
                          controller: cubit.nameController,
                          hint: LocaleKeys.enterYourName.tr(),
                          prefixIcon: Icon(Icons.person),
                        ),
                        InputTitle(title: LocaleKeys.phone.tr()),
                        CustomTextFormFieldWidget(
                          validator: (String? value) {},
                          controller: cubit.phoneController,
                          readOnly: true,
                          hint: LocaleKeys.enterPhoneNumber.tr(),
                          prefixIcon: Icon(Icons.phone_android),
                        ),
                        InputTitle(title: LocaleKeys.email.tr()),
                        CustomTextFormFieldWidget(
                          validator: (String? value) {},
                          controller: cubit.emailController,
                          readOnly: true,
                          hint: LocaleKeys.enterEmail.tr(),
                          prefixIcon: Icon(Icons.email),
                        ),
                        InputTitle(title: LocaleKeys.currentPassword.tr()),
                        BlocBuilder<ProfileCubit, ProfileState>(
                          buildWhen: (previous, current) => current is ProfilePasswordVisibilityChanged,
                          builder: (context, state) {
                            return CustomTextFormFieldWidget(
                              validator: (String? value) {},
                              controller: cubit.currentPasswordController,
                              hint: LocaleKeys.enterCurrentPassword.tr(),
                              obscureText: !cubit.isPasswordVisible,
                              prefixIcon: Icon(Icons.lock_outline),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  cubit.isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                                  color: AppColors.mainColor,
                                ),
                                onPressed: cubit.togglePasswordVisibility,
                              ),
                            );
                          },
                        ),
                        InputTitle(title: LocaleKeys.newPassword.tr()),
                        BlocBuilder<ProfileCubit, ProfileState>(
                          buildWhen: (previous, current) => current is ProfilePasswordVisibilityChanged,
                          builder: (context, state) {
                            return CustomTextFormFieldWidget(
                              validator: (String? value) {},
                              controller: cubit.newPasswordController,
                              hint: LocaleKeys.enterNewPassword.tr(),
                              obscureText: !cubit.isNewPasswordVisible,
                              prefixIcon: Icon(Icons.lock_outline),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  cubit.isNewPasswordVisible ? Icons.visibility : Icons.visibility_off,
                                  color: AppColors.mainColor,
                                ),
                                onPressed: cubit.toggleNewPasswordVisibility,
                              ),
                            );
                          },
                        ),
                        InputTitle(title: LocaleKeys.confirmNewPassword.tr()),
                        BlocBuilder<ProfileCubit, ProfileState>(
                          buildWhen: (previous, current) => current is ProfilePasswordVisibilityChanged,
                          builder: (context, state) {
                            return CustomTextFormFieldWidget(
                              controller: cubit.confirmPasswordController,
                              hint: LocaleKeys.reenterNewPassword.tr(),
                              obscureText: !cubit.isConfirmPasswordVisible,
                              prefixIcon: Icon(Icons.lock_outline),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  cubit.isConfirmPasswordVisible ? Icons.visibility : Icons.visibility_off,
                                  color: AppColors.mainColor,
                                ),
                                onPressed: cubit.toggleConfirmPasswordVisibility,
                              ),
                              validator: (String? value) {},
                            );
                          },
                        ),
                        SizedBox(height: 30.h),
                        state is ProfileLoading
                            ? Center(child: CircularProgressIndicator(color: AppColors.mainColor))
                            : Center(
                          child: CustomElevatedButtonWidget(
                            btnWidth: double.infinity,
                            btnHeight: 50.h,
                            text: LocaleKeys.saveChanges.tr(),
                            onPressed: () {
                              final isNameChanged = cubit.nameController.text != cubit.profileData?.name;
                              final isPasswordFieldsNotEmpty =
                                  cubit.currentPasswordController.text.isNotEmpty &&
                                      cubit.newPasswordController.text.isNotEmpty &&
                                      cubit.confirmPasswordController.text.isNotEmpty;

                              if (isPasswordFieldsNotEmpty) {
                                cubit.changePassword({
                                  "current_password": cubit.currentPasswordController.text,
                                  "new_password": cubit.newPasswordController.text,
                                }, context);
                              }

                              if (isNameChanged) {
                                final updatedData = {
                                  "name": cubit.nameController.text,
                                };
                                cubit.updateProfile(updatedData, context);
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.mainColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30.r),
                              ),
                              textStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                  color: AppColors.white,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w500),
                            ),
                          ),
                        ),
                        SizedBox(height: 40.h),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
