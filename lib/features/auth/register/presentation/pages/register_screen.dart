import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freshBakes/config/routes/app_routes.dart';
import 'package:freshBakes/core/utils/app_colors.dart';
import 'package:freshBakes/core/validations/app_validation.dart';
import 'package:freshBakes/features/auth/register/presentation/manager/register_cubit.dart';
import 'package:freshBakes/generated/locale_keys.g.dart';
import 'package:freshBakes/injection_container.dart';
import 'package:freshBakes/shared_widgets/buttons/elevated_btn_widget.dart';
import 'package:freshBakes/shared_widgets/custom_text_form_field.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:easy_localization/easy_localization.dart';

class RegisterScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: AppBar(
          surfaceTintColor: Colors.transparent,
          automaticallyImplyLeading: false,
          title: Column(
            children: <Widget>[
              SizedBox(height: 10.h),
              Text(LocaleKeys.register.tr(),
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    fontSize: 24.sp,
                  )),
            ],
          ),
          centerTitle: true,
          toolbarHeight: 45.h,
          elevation: 0,
          backgroundColor: Colors.transparent,
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
          child: BlocBuilder<RegisterCubit, RegisterState>(
            builder: (BuildContext context, RegisterState state) {
              final RegisterCubit cubit = context.read<RegisterCubit>();

              return Form(
                key: cubit.formKey,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Center(
                        child: Text(
                          LocaleKeys.registerSubtitle.tr(),
                          style: Theme.of(context)
                              .textTheme
                              .titleSmall
                              ?.copyWith(fontWeight: FontWeight.w300),
                        ),
                      ),
                      SizedBox(height: 20.h),

                      _buildInputTitle(context, LocaleKeys.name.tr()),
                      CustomTextFormFieldWidget(
                        controller: cubit.nameController,
                        hint: LocaleKeys.enterName.tr(),
                        prefixIcon:
                        Icon(Icons.person_outline, color: AppColors.stroke),
                        validator: (value) =>
                            AppValidator.nameValidation(value),
                        onChange: (value) => cubit.checkFormValidity(),
                      ),
                      SizedBox(height: 15.h),

                      _buildInputTitle(context, LocaleKeys.email.tr()),
                      CustomTextFormFieldWidget(
                        controller: cubit.emailController,
                        hint: LocaleKeys.enterEmail.tr(),
                        prefixIcon: Icon(Icons.email_outlined,
                            color: AppColors.stroke),
                        validator: (value) =>
                            AppValidator.emailValidation(value),
                        onChange: (value) => cubit.checkFormValidity(),
                      ),
                      SizedBox(height: 15.h),

                      _buildInputTitle(context, LocaleKeys.phone.tr()),
                      CustomTextFormFieldWidget(textInputType: TextInputType.phone,
                        controller: cubit.phoneController,
                        hint: LocaleKeys.enterPhone.tr(),
                        prefixIcon:
                        Icon(Icons.phone_outlined, color: AppColors.stroke),
                        validator: (value) =>
                            AppValidator.phoneValidation(value),
                        onChange: (value) => cubit.checkFormValidity(),
                      ),
                      SizedBox(height: 15.h),

                      _buildInputTitle(context, LocaleKeys.password.tr()),
                      CustomTextFormFieldWidget(
                        controller: cubit.passwordController,
                        hint: LocaleKeys.enterPassword.tr(),
                        obscureText: !cubit.isPasswordVisible,
                        prefixIcon:
                        Icon(Icons.lock_outline, color: AppColors.stroke),
                        suffixIcon: IconButton(
                          icon: Icon(
                            cubit.isPasswordVisible
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                            color: AppColors.stroke,
                          ),
                          onPressed: cubit.togglePasswordVisibility,
                        ),
                        validator: (value) =>
                            AppValidator.passwordValidation(value),
                        onChange: (value) => cubit.checkFormValidity(),
                      ),
                      SizedBox(height: 15.h),

                      _buildInputTitle(context, LocaleKeys.confirmPassword.tr()),
                      CustomTextFormFieldWidget(
                        controller: cubit.confirmPasswordController,
                        hint: LocaleKeys.reEnterPassword.tr(),
                        obscureText: !cubit.isConfirmPasswordVisible,
                        prefixIcon:
                        Icon(Icons.lock_outline, color: AppColors.stroke),
                        suffixIcon: IconButton(
                          icon: Icon(
                            cubit.isConfirmPasswordVisible
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                            color: AppColors.stroke,
                          ),
                          onPressed: cubit.toggleConfirmPasswordVisibility,
                        ),
                        validator: (value) => AppValidator.confirmPasswordValidation(
                            value, cubit.passwordController.text),
                        onChange: (value) => cubit.checkFormValidity(),
                      ),
                      SizedBox(height: 15.h),

                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: LocaleKeys.termsPrefix.tr(),
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(color: AppColors.mainTextColor),
                            ),
                            TextSpan(
                              text: LocaleKeys.terms.tr(),
                              style: Theme.of(context).textTheme.bodySmall,
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {  Navigator.pushNamed(
                                    context, AppRoutes.termsAndConditionsScreen);
                                 },
                            ),
                            TextSpan(
                              text: LocaleKeys.and.tr(),
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(color: AppColors.mainTextColor),
                            ),
                            TextSpan(
                              text: LocaleKeys.privacy.tr(),
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: AppColors.secondColor,
                                decoration: TextDecoration.underline,
                                decorationColor: AppColors.secondColor,
                              ),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  Navigator.pushNamed(
                                      context, AppRoutes.termsAndConditionsScreen);
                                },
                            ),
                            TextSpan(
                              text: LocaleKeys.our.tr(),
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(color: AppColors.mainTextColor),
                            ),
                          ],
                        ),
                        textAlign: TextAlign.start,
                      ),
                      SizedBox(height: 20.h),

                      BlocBuilder<RegisterCubit, RegisterState>(
                        builder: (BuildContext context, RegisterState state) {
                          final cubit = context.read<RegisterCubit>();

                          if (state is RegisterLoading) {
                            return Center(
                                child: CircularProgressIndicator(
                                  color: AppColors.mainColor,
                                ));
                          }

                          bool isButtonActive =
                          (state is RegisterFormChecked) ? state.isValid : false;

                          return CustomElevatedButtonWidget(
                            btnWidth: double.infinity,
                            btnHeight: 55.h,
                            text: LocaleKeys.register.tr(),
                            onPressed: isButtonActive
                                ? () {
                              if (!cubit.formKey.currentState!.validate()) {
                                cubit.checkFormValidity();
                                return;
                              } else {
                                FocusScope.of(context).unfocus();
                                cubit.registerUser(context);
                              }
                            }
                                : () {},
                            textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppColors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 16.sp,
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: isButtonActive
                                  ? AppColors.mainColor
                                  : Colors.grey,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30.r),
                              ),
                            ),
                          );
                        },
                      ),
                      SizedBox(height: 20.h),
                      Center(
                        child: Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: LocaleKeys.alreadyHaveAccount.tr(),
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(color: AppColors.mainTextColor),
                              ),
                              TextSpan(
                                text: LocaleKeys.signIn.tr(),
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: AppColors.secondColor,
                                  decoration: TextDecoration.underline,
                                  decorationColor: AppColors.secondColor,
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    Navigator.pushNamed(
                                        context, AppRoutes.signInScreen);
                                  },
                              ),
                            ],
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildInputTitle(BuildContext context, String title) {
    return Padding(
      padding: EdgeInsets.only(bottom: 10.h),
      child: Text(
        title,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          fontSize: 14.sp,
          fontWeight: FontWeight.w400,
          color: AppColors.mainTextColor,
        ),
      ),
    );
  }
}
