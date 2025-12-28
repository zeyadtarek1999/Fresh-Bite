import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:FreshBite/core/utils/app_colors.dart';
import 'package:FreshBite/core/validations/app_validation.dart';
import 'package:FreshBite/generated/locale_keys.g.dart';
import 'package:FreshBite/injection_container.dart';
import 'package:FreshBite/shared_widgets/buttons/elevated_btn_widget.dart';
import 'package:FreshBite/shared_widgets/custom_text_form_field.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:FreshBite/shared_widgets/custom_app_bar/custom_app_bar.dart';
import 'package:FreshBite/features/auth/forget_password/presentation/manager/forger_pass_cubit/forget_pass_cubit.dart';
import 'package:FreshBite/features/auth/forget_password/presentation/manager/otp_cubit/otp_cubit.dart';

class ChangePassScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: LocaleKeys.forgotPassword.tr()),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
        child: BlocBuilder<ForgetPassCubit, ForgetPassState>(
          builder: (BuildContext context, ForgetPassState state) {
            final ForgetPassCubit cubit = context.read<ForgetPassCubit>();

            return Form(
              key: cubit.changeFormKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    /// Password Field
                    _buildInputTitle(context, LocaleKeys.newPassword.tr()),
                    CustomTextFormFieldWidget(
                      controller: cubit.passwordController,
                      hint: LocaleKeys.enterPassword.tr(),
                      obscureText: !cubit.isPasswordVisible,

                      suffixIcon: IconButton(
                        icon: Icon(
                          cubit.isPasswordVisible ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                          color: AppColors.stroke,
                        ),
                        onPressed: cubit.togglePasswordVisibility,
                      ),
                      validator: (String? value) => AppValidator.passwordValidation(value),
                      onChange: (String value) => cubit.checkFormChangeValidity(),
                    ),
                    SizedBox(height: 15.h),

                    /// Confirm Password Field
                    _buildInputTitle(context, LocaleKeys.confirmPassword.tr()),
                    CustomTextFormFieldWidget(
                      controller: cubit.confirmPasswordController,
                      hint: LocaleKeys.reEnterPassword.tr(),
                      obscureText: !cubit.isConfirmPasswordVisible,

                      suffixIcon: IconButton(
                        icon: Icon(
                          cubit.isConfirmPasswordVisible ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                          color: AppColors.stroke,
                        ),
                        onPressed: cubit.toggleConfirmPasswordVisibility,
                      ),
                      validator: (String? value) => AppValidator.confirmPasswordValidation(value, cubit.passwordController.text),
                      onChange: (String value) => cubit.checkFormChangeValidity(),
                    ),
                    SizedBox(height: 25.h),

                    BlocBuilder<ForgetPassCubit, ForgetPassState>(
                      builder: (BuildContext context, ForgetPassState state) {
                        bool isButtonActive = cubit.isChangeValid;

                        return CustomElevatedButtonWidget(
                          btnWidth: double.infinity,
                          btnHeight: 55.h,
                          text: state is ChangePassLoading ? LocaleKeys.changing.tr() : LocaleKeys.continu.tr(),
                          onPressed: (){
                            // Get OTP from OtpCubit and call resetPassword
                            final otpCubit = context.read<OtpCubit>();
                            cubit.resetPassword(context, otpCubit.otpController.text);
                          }, textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 16.sp,
                        ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: isButtonActive ? AppColors.mainColor : Colors.grey,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30.r),
                            ),
                          ),
                        );
                      },
                    ),

                    SizedBox(height: 20.h),
                  ],
                ),
              ),
            );
          },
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

