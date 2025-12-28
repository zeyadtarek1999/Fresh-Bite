import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:meta/meta.dart';

import '../../../../../../config/routes/app_routes.dart';
import '../../../../../../core/services/alert_service.dart';
import '../../../../../../core/enum/alert_enum.dart';
import '../../../../../../generated/locale_keys.g.dart';
import '../../../../../../injection_container.dart';
import '../../../domain/use_cases/forget_pass_uc.dart';
import '../../../domain/use_cases/verify_forget_pass_uc.dart';

part 'otp_state.dart';

class OtpCubit extends Cubit<OtpState> {
  final ForgetPasswordUseCase forgetPasswordUseCase;
  final VerifyForgetPasswordUseCase verifyForgetPasswordUseCase;

  OtpCubit({
    required this.forgetPasswordUseCase,
    required this.verifyForgetPasswordUseCase,
  }) : super(OtpInitial());

  final TextEditingController otpController = TextEditingController();

  final int initialTime = 300; // 5 minutes countdown
  Timer? _timer;
  int _secondsRemaining = 300;
  bool canResendOtp = false;

  /// Start OTP countdown timer
  void startTimer() {
    if (!isClosed) emit(OtpLoading());
    _secondsRemaining = initialTime;
    canResendOtp = false;
    
    _timer?.cancel(); // Cancel any existing timer
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        _secondsRemaining--;
        if (!isClosed) emit(OtpTimerUpdate(_secondsRemaining));
      } else {
        timer.cancel();
        if (!isClosed) emit(OtpExpired());
        canResendOtp = true;
      }
    });
  }

  String get timerText {
    int minutes = _secondsRemaining ~/ 60;
    int seconds = _secondsRemaining % 60;
    return "${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}";
  }

  /// Resend OTP and reset the timer
  Future<void> resendOtp(String email, BuildContext context) async {
    if (!canResendOtp) {
      return;
    }

    _timer?.cancel();
    startTimer();
    if (!isClosed) emit(OtpResent());

    try {
      await forgetPasswordUseCase.forgetPassword(email);
    } catch (e) {
      if (context.mounted) {
        getIt<AlertService>().showAlert(
          context: context,
          title: LocaleKeys.error.tr(),
          subtitle: e.toString(),
          status: AlertStatus.error,
        );
      }
    }
  }

  /// Submit the OTP for verification
  Future<void> submitOtp(String email, BuildContext context) async {
    if (otpController.text.isEmpty) {
      if (!isClosed) emit(OtpError(LocaleKeys.otpEmpty.tr()));
      return;
    }

    if (otpController.text.length != 6) {
      if (!isClosed) emit(OtpError(LocaleKeys.otpInvalid.tr()));
      return;
    }

    try {
      await verifyForgetPasswordUseCase.verifyForgetPassword(
        email,
        otpController.text,
      );
      
      if (!isClosed) emit(OtpVerified());
      
      Fluttertoast.showToast(
        msg: LocaleKeys.otpSuccess.tr(),
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.BOTTOM,
      );
      
      // Navigate to change password screen
      if (context.mounted) {
        Navigator.pushNamed(context, AppRoutes.changePassScreen);
      }
    } catch (e) {
      if (!isClosed) emit(OtpError(LocaleKeys.otpInvalid.tr()));
    }
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    try {
      otpController.dispose();
    } catch (_) {}
    return super.close();
  }
}
