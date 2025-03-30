import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

part 'otp_state.dart';

class OtpCubit extends Cubit<OtpState> {
  OtpCubit() : super(OtpInitial());

  final TextEditingController otpController = TextEditingController();
  final int initialTime = 300; /// 5 minutes countdown
  late Timer _timer;
  int _secondsRemaining = 300;

  void startTimer() {
    emit(OtpLoading());
    _secondsRemaining = initialTime;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        _secondsRemaining--;
        emit(OtpTimerUpdate(_secondsRemaining));
      } else {
        timer.cancel();
        emit(OtpExpired());
      }
    });
  }

  String get timerText {
    int minutes = _secondsRemaining ~/ 60;
    int seconds = _secondsRemaining % 60;
    return "${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}";
  }

  void resendOtp() {
    _timer.cancel();
    startTimer();
    emit(OtpResent());
  }

  void submitOtp() {
    if (otpController.text.length == 4) {
      emit(OtpVerified());
    } else {
      emit(OtpError("الرجاء إدخال رمز التحقق"));
    }
  }

  @override
  Future<void> close() {
    _timer.cancel();
    otpController.dispose();
    return super.close();
  }
}
