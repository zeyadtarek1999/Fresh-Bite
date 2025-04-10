import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freshBakes/features/auth/forget_password/presentation/manager/forger_pass_cubit/forget_pass_cubit.dart';
import 'package:freshBakes/generated/locale_keys.g.dart';
import 'package:freshBakes/injection_container.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:freshBakes/core/utils/app_colors.dart';
import 'package:freshBakes/shared_widgets/buttons/elevated_btn_widget.dart';
import 'package:easy_localization/easy_localization.dart';
import 'dart:ui' as ui;

class OtpPopup extends StatefulWidget {
  final String email;
  final VoidCallback onSubmit;

  const OtpPopup({
    Key? key,
    required this.email,
    required this.onSubmit,
  }) : super(key: key);

  @override
  State<OtpPopup> createState() => _OtpPopupState();
}

class _OtpPopupState extends State<OtpPopup> {
  @override
  void initState() {
    getIt<ForgetPassCubit>().startTimer();    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      backgroundColor: Colors.white,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 24.h),
        child: BlocConsumer<ForgetPassCubit, ForgetPassState>(
          listener: (BuildContext context, ForgetPassState state) {
            if (state is OtpVerified) {
              Navigator.pop(context);
              widget.onSubmit();
            }
            if (state is OtpError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message)),
              );
            }
          },
          builder: (BuildContext context, ForgetPassState state) {
            final ForgetPassCubit cubit = context.read<ForgetPassCubit>();

            return Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Icon(Icons.close, color: Colors.black, size: 24.w),
                    ),
                    Text(
                      LocaleKeys.otpTitle.tr(),
                      style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 22.sp,
                      ),
                    ),
                    SizedBox(width: 20.w),
                  ],
                ),
                SizedBox(height: 25.h),
                Text(
                  LocaleKeys.otpDescription.tr(),
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontSize: 12.sp,
                    color: AppColors.mainTextColor,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  widget.email,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontSize: 12.sp,
                    color: AppColors.mainTextColor,
                  ),
                ),
                SizedBox(height: 12.h),
                BlocBuilder<ForgetPassCubit, ForgetPassState>(
                  builder: (BuildContext context, ForgetPassState state) {
                    String timerText = cubit.timerText;
                    return Text(
                      timerText,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 14.sp,
                        color: AppColors.mainTextColor,
                      ),
                    );
                  },
                ),
                SizedBox(height: 20.h),
                Directionality(
                  textDirection: ui.TextDirection.ltr,
                  child: PinCodeTextField(
                    appContext: context,
                    length: 6,
                    controller: cubit.otpController,
                    keyboardType: TextInputType.number,
                    textStyle: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
                    pinTheme: PinTheme(
                      shape: PinCodeFieldShape.box,
                      borderRadius: BorderRadius.circular(10.r),
                      fieldHeight: 35.w,
                      fieldWidth: 35.w,
                      activeColor: AppColors.mainColor,
                      selectedColor: AppColors.secondColor,
                      inactiveColor: Colors.grey,
                    ),
                    onChanged: (String value) {},
                  ),
                ),
                SizedBox(height: 12.h),
                BlocBuilder<ForgetPassCubit, ForgetPassState>(
                  builder: (BuildContext context, ForgetPassState state) {
                    return RichText(
                      text: TextSpan(
                        children: <InlineSpan>[
                          TextSpan(
                            text: LocaleKeys.didntReceive.tr(),
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppColors.mainTextColor,
                            ),
                          ),
                          TextSpan(
                            text: LocaleKeys.resend.tr(),
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: cubit.canResendOtp
                                  ? AppColors.red
                                  : AppColors.hintColor,
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = cubit.canResendOtp
                                  ? () => cubit.resendOtp(widget.email)
                                  : null,
                          ),
                        ],
                      ),
                    );
                  },
                ),
                SizedBox(height: 25.h),
                BlocBuilder<ForgetPassCubit, ForgetPassState>(
                  builder: (BuildContext context, ForgetPassState state) {
                    return CustomElevatedButtonWidget(
                      btnWidth: double.infinity,
                      btnHeight: 50.h,
                      textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.white,
                        fontWeight: FontWeight.w500,
                        fontSize: 16.sp,
                      ),
                      text: LocaleKeys.continu.tr(),
                      onPressed: () => cubit.submitOtp(widget.email, context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.mainColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30.r),
                        ),
                      ),
                    );
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
