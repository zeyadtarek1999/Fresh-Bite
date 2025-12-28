import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:easy_localization/easy_localization.dart';
import 'dart:ui' as ui;

import '../../../../../core/utils/app_colors.dart';
import '../../../../../generated/locale_keys.g.dart';
import '../../../../../shared_widgets/buttons/elevated_btn_widget.dart';
import '../manager/otp_cubit/otp_cubit.dart';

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
  late TextEditingController _otpController;
  bool _isDisposed = false;

  @override
  void initState() {
    super.initState();
    _otpController = TextEditingController();
    context.read<OtpCubit>().startTimer();
  }



  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OtpCubit>();

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      backgroundColor: Colors.white,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 24.h),
        child: BlocConsumer<OtpCubit, OtpState>(
          listener: (context, state) {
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
          builder: (context, state) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                /// Header with close button and title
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
                        fontSize: 19.sp,
                      ),
                    ),
                    SizedBox(width: 20.w),
                  ],
                ),
                SizedBox(height: 25.h),

                /// Email and description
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

                /// Countdown timer
                BlocBuilder<OtpCubit, OtpState>(
                  builder: (context, _) {
                    return Text(
                      cubit.timerText,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 14.sp,
                        color: AppColors.mainTextColor,
                      ),
                    );
                  },
                ),
                SizedBox(height: 20.h),

                /// OTP Input
                Directionality(
                  textDirection: ui.TextDirection.ltr,
                  child: PinCodeTextField(
                    appContext: context,
                    length: 6,
                    controller: _otpController,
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
                    onChanged: (value) {},
                  ),
                ),
                SizedBox(height: 12.h),

                /// Resend OTP
                BlocBuilder<OtpCubit, OtpState>(
                  builder: (context, _) {
                    return RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: LocaleKeys.didntReceive.tr(),
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppColors.mainTextColor,
                            ),
                          ),
                          TextSpan(
                            text: LocaleKeys.resend.tr(),
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: cubit.canResendOtp ? AppColors.red : AppColors.hintColor,
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = cubit.canResendOtp
                                  ? () => cubit.resendOtp(widget.email, context)
                                  : null,
                          ),
                        ],
                      ),
                    );
                  },
                ),
                SizedBox(height: 25.h),

                /// Submit OTP
                CustomElevatedButtonWidget(
                  btnWidth: double.infinity,
                  btnHeight: 50.h,
                  textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.white,
                    fontWeight: FontWeight.w500,
                    fontSize: 16.sp,
                  ),
                  text: LocaleKeys.continu.tr(),
                  onPressed: () {
                    final otp = _otpController.text.trim();
                    if (otp.length == 6) {
                      cubit.otpController.text = otp;
                      cubit.submitOtp(widget.email, context);
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(LocaleKeys.otpInvalid.tr())),
                      );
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
            );
          },
        ),
      ),
    );
  }
}
