import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:freshBakes/config/routes/app_routes.dart';
import 'package:freshBakes/core/enum/alert_enum.dart';
import 'package:freshBakes/core/services/alert_service.dart';
import 'package:freshBakes/features/auth/forget_password/domain/use_cases/forget_pass_uc.dart';
import 'package:freshBakes/features/auth/forget_password/domain/use_cases/reset_pass_uc.dart';
import 'package:freshBakes/features/auth/forget_password/domain/use_cases/verify_forget_pass_uc.dart';
 import 'package:freshBakes/features/auth/forget_password/presentation/widgets/otp_pop_up_widget.dart';
import 'package:freshBakes/generated/locale_keys.g.dart';
import 'package:freshBakes/injection_container.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:meta/meta.dart';

part 'forget_pass_state.dart';

class ForgetPassCubit extends Cubit<ForgetPassState> {
  final ForgetPasswordUseCase forgetPasswordUseCase;
  final VerifyForgetPasswordUseCase verifyForgetPasswordUseCase;
  final ResetPasswordUseCase resetPasswordUseCase;

  ForgetPassCubit({
    required this.forgetPasswordUseCase,
    required this.verifyForgetPasswordUseCase,
    required this.resetPasswordUseCase,
  }) : super(ForgetPassInitial());

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final changeFormKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController otpController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  bool isPasswordVisible = false;
  bool isConfirmPasswordVisible = false;

  final int initialTime = 300; /// 5 minutes countdown
  late Timer _timer;
  int _secondsRemaining = 300;

  bool canResendOtp = false; /// To track if resend is enabled

  /// Start OTP countdown timer
  void startTimer() {
    emit(OtpLoading());
    _secondsRemaining = initialTime;
    canResendOtp = false; /// Disable resend OTP initially
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        _secondsRemaining--;
        emit(OtpTimerUpdate(_secondsRemaining));
      } else {
        timer.cancel();
        emit(OtpExpired());
        canResendOtp = true; /// Enable resend OTP when timer expires
      }
    });
  }

  String get timerText {
    int minutes = _secondsRemaining ~/ 60;
    int seconds = _secondsRemaining % 60;
    return "${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}";
  }

  /// Resend OTP and reset the timer
  void resendOtp(String email) async {
    if (!canResendOtp) {
      return;
    }

    _timer.cancel();
    startTimer();
    emit(OtpResent());

    try {
       final result = await forgetPasswordUseCase.forgetPassword(email);

       Fluttertoast.showToast(
        msg: '${result.data.otp}',
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 5,
      );
    } catch (e) {
      Fluttertoast.showToast(
        msg: LocaleKeys.errorOccurred.tr(),
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 5,
      );
    }
  }

  /// Submit the OTP for verification
  Future<void> submitOtp(String email ,BuildContext context) async {
    if (otpController.text.isNotEmpty) {
      try {
        /// Call verify OTP API
        await verifyForgetPasswordUseCase.verifyForgetPassword(email, otpController.text);
        emit(OtpVerified());
        Fluttertoast.showToast(
          msg: LocaleKeys.otpSuccess.tr(),
          toastLength: Toast.LENGTH_LONG,
          gravity: ToastGravity.BOTTOM,
        );
        /// Proceed to change password screen
        Navigator.pushNamed(context  ,AppRoutes.changePassScreen);
      } catch (e) {
        emit(OtpError(LocaleKeys.otpInvalid.tr()));

      }
    } else {
      emit(OtpError(LocaleKeys.otpEmpty.tr()));
    }
  }

  /// Toggle password visibility
  void togglePasswordVisibility() {
    isPasswordVisible = !isPasswordVisible;
    emit(ForgetPassPasswordVisibilityChanged(isPasswordVisible));
    checkFormValidity();
  }

  /// Toggle confirm password visibility
  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible = !isConfirmPasswordVisible;
    emit(ForgetPassConfirmPasswordVisibilityChanged(isConfirmPasswordVisible));
    checkFormValidity();
  }

  /// Check the form validity
  void checkFormValidity() {
    final isValid = formKey.currentState?.validate() ?? false;
    emit(ForgetPassFormChecked(isValid));
  }

 bool isChangeValid =false;
  void checkFormChangeValidity() {
    isChangeValid = changeFormKey.currentState?.validate() ?? false;
    emit(ForgetPassFormChecked(isChangeValid));
  }

  /// Send the reset link via email and trigger OTP flow
  Future<void> sendResetLink(BuildContext context) async {
    if (!formKey.currentState!.validate()) {
      checkFormValidity();
      return;
    }

    emit(ForgetPassLoading());

    try {
      final result = await forgetPasswordUseCase.forgetPassword(emailController.text);

      Fluttertoast.showToast(
        msg: result.data.otp.toString(),
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 5,
      );

      emit(ForgetPassSuccess());
      showDialog(
        context: context,
        builder: (context) => OtpPopup(
          email: emailController.text,
          onSubmit: () {
            Navigator.pushNamed(context, AppRoutes.changePassScreen);

           },
        ),
      );
    } catch (e) {
      Fluttertoast.showToast(
        msg: LocaleKeys.errorOccurred.tr(),
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 5,
      );

      emit(ForgetPassError(LocaleKeys.errorOccurred.tr()));
      checkFormValidity();
    }
  }
  //// Reset the password
  Future<void> resetPassword(BuildContext context) async {
    final email = emailController.text;
    final otp = otpController.text;
    final newPassword = passwordController.text;
    if (newPassword != confirmPasswordController.text) {
      /// Show error alert for mismatched passwords
      Fluttertoast.showToast(
          msg:  LocaleKeys.passwordMismatch.tr(),
          toastLength: Toast.LENGTH_LONG,
          gravity: ToastGravity.BOTTOM,
          timeInSecForIosWeb: 1,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16.0
      );
      return;
    }

    try {
      ChangePassLoading();
      await resetPasswordUseCase.execute(email, otp, newPassword);

       getIt<AlertService>().showAlert(
        context: context,
         title: LocaleKeys.success.tr(),
         subtitle: LocaleKeys.passwordChanged.tr(),
        status: AlertStatus.success,
      );
      emit(ForgetPassSuccess( ));

       Navigator.pushNamed(context, AppRoutes.signInScreen);
    } catch (e) {
      Fluttertoast.showToast(
          msg: e.toString(),
          toastLength: Toast.LENGTH_LONG,
          gravity: ToastGravity.BOTTOM,
          timeInSecForIosWeb: 1,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16.0
      );
      emit(ForgetPassError(e.toString()));
    }
  }


  /// Close the cubit and dispose resources
  @override
  Future<void> close() {
    _timer.cancel();
    otpController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    return super.close();
  }
}
