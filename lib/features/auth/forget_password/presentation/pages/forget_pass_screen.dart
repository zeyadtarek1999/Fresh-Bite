import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
 import 'package:freshBakes/core/utils/app_colors.dart';
import 'package:freshBakes/core/validations/app_validation.dart';
 import 'package:freshBakes/generated/locale_keys.g.dart';
import 'package:freshBakes/injection_container.dart';
import 'package:freshBakes/shared_widgets/buttons/elevated_btn_widget.dart';
import 'package:freshBakes/shared_widgets/custom_text_form_field.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:freshBakes/shared_widgets/custom_app_bar/custom_app_bar.dart';
import 'package:freshBakes/features/auth/forget_password/presentation/manager/forger_pass_cubit/forget_pass_cubit.dart';
import 'package:easy_localization/easy_localization.dart';

class ForgetPassScreen extends StatelessWidget {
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
              key: cubit.formKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    _buildInputTitle(context, LocaleKeys.enterEmailTitle.tr()),
                    SizedBox(height: 15.h),
                    CustomTextFormFieldWidget(
                      controller: cubit.emailController,
                      hint: LocaleKeys.enterEmail.tr(),
                      prefixIcon: Icon(Icons.email_outlined, color: AppColors.stroke),
                      validator: (value) => AppValidator.emailValidation(value),
                      onChange: (value) => cubit.checkFormValidity(),
                    ),
                    SizedBox(height: 25.h),

                    BlocBuilder<ForgetPassCubit, ForgetPassState>(
                      builder: (BuildContext context, ForgetPassState state) {
                        bool isButtonActive = (state is ForgetPassFormChecked) ? state.isValid : false;
                        final cubit = context.read<ForgetPassCubit>();

                        return CustomElevatedButtonWidget(
                          btnWidth: double.infinity,
                          btnHeight: 55.h,
                          text: state is ForgetPassLoading
                              ? LocaleKeys.sending.tr()
                              : LocaleKeys.continueText.tr(),
                          onPressed: isButtonActive
                              ? () {
                            FocusScope.of(context).unfocus();
                            cubit.sendResetLink(context);
                          }
                              : () {},
                          textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 16.sp,
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                            isButtonActive ? AppColors.mainColor : Colors.grey,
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
