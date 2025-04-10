import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freshBakes/config/routes/app_routes.dart';
import 'package:freshBakes/core/utils/app_colors.dart';
import 'package:freshBakes/core/validations/app_validation.dart';
import 'package:freshBakes/features/auth/sign_in/presentation/manager/sign_in_cubit.dart';
import 'package:freshBakes/gen/assets.gen.dart';
import 'package:freshBakes/generated/locale_keys.g.dart';
import 'package:freshBakes/injection_container.dart';
import 'package:freshBakes/shared_widgets/buttons/elevated_btn_widget.dart';
import 'package:freshBakes/shared_widgets/custom_text_form_field.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SignInScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(onTap: () =>         FocusScope.of(context).unfocus()
      ,
      child: Scaffold(
        appBar: AppBar(
          surfaceTintColor: Colors.transparent,
          automaticallyImplyLeading: false,
          title: Column(
            children: <Widget>[
              SizedBox(height: 10.h),
              Text(
                LocaleKeys.signIn.tr(),
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: 24.sp,
                ),
              ),
            ],
          ),
          centerTitle: true,
          toolbarHeight: 45.h,
          elevation: 0,
          backgroundColor: Colors.transparent,
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
          child: BlocBuilder<SignInCubit, SignInState>(
            builder: (BuildContext context, SignInState state) {
              final cubit = context.read<SignInCubit>();

              return Form(
                key: cubit.formKey,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Center(
                        child: Text(
                          LocaleKeys.signInSubtitle.tr(),

                          style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w300),
                        ),
                      ),
                      SizedBox(height: 20.h),

                      // Email Field
                      _buildInputTitle(context, LocaleKeys.email.tr()),
                      CustomTextFormFieldWidget(
                        controller: cubit.emailController,
                        hint: LocaleKeys.enterEmail.tr(),
                         validator: AppValidator.emailValidation,
                        suffixIcon:Padding(
                          padding:   EdgeInsets.all(14.0.w),
                          child: Assets.icons.email.svg( ),
                        ),
                        onChange: (String value) => cubit.checkFormValidity(),
                      ),
                      SizedBox(height: 15.h),

                      // Password Field
                      _buildInputTitle(context, LocaleKeys.password.tr()),
                      BlocBuilder<SignInCubit, SignInState>(
                        buildWhen: (previous, current) => current is SignInPasswordVisibilityChanged,
                        builder: (context, _) {
                          return CustomTextFormFieldWidget(
                            controller: cubit.passwordController,
                            hint:LocaleKeys.enterPassword.tr(),
                            obscureText: !cubit.isPasswordVisible,
                             suffixIcon: IconButton(
                              icon: Icon(
                                cubit.isPasswordVisible ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                                color: AppColors.stroke,
                              ),
                              onPressed: cubit.togglePasswordVisibility,
                            ),
                            validator: AppValidator.passwordValidation,
                            onChange: (String value) => cubit.checkFormValidity(),
                          );
                        },
                      ),
                      SizedBox(height: 10.h),

                      TextButton(
                        onPressed: () {
                          FocusScope.of(context).unfocus();                            Navigator.pushNamed(context, AppRoutes.forgetPassScreen);
                        },
                        child: Text(
                          LocaleKeys.forgotPassword.tr(),
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.secondColor,
                            decoration: TextDecoration.underline,
                            decorationColor: AppColors.secondColor,

                          ),
                        ),
                      ),

                      SizedBox(height: 10.h),

                      // Sign In Button
                      BlocBuilder<SignInCubit, SignInState>(
                        builder: (context, state) {
                          if (state is SignInLoading) {
                            return Center(child: CircularProgressIndicator(color: AppColors.mainColor));
                          }

                          final isButtonActive = (state is SignInFormChecked) ? state.isValid : false;

                          return CustomElevatedButtonWidget(
                            btnWidth: double.infinity,
                            btnHeight: 55.h,
                            text: LocaleKeys.signIn.tr(),
                            onPressed: isButtonActive
                                ? () {
                              if (!cubit.formKey.currentState!.validate()) {
                                cubit.checkFormValidity();
                                return;
                              } else {
                                FocusScope.of(context).unfocus();
                                cubit.signIn(context);
                              }
                            }
                                : () {},
                            textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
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

                      // Sign Up Link
                      Center(
                        child: Text.rich(
                          TextSpan(
                            children: <InlineSpan>[
                              TextSpan(
                                text: LocaleKeys.noAccount.tr(),
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.mainTextColor),
                              ),
                              TextSpan(
                                text: LocaleKeys.createAccount.tr(),
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: AppColors.secondColor,
                                  decoration: TextDecoration.underline,
                                  decorationColor: AppColors.secondColor,

                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () { FocusScope.of(context).unfocus();
                                    Navigator.pushNamed(context, AppRoutes.registerScreen);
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
