part of 'otp_cubit.dart';

@immutable
abstract class OtpState {}

class OtpInitial extends OtpState {}

class OtpLoading extends OtpState {}

class OtpTimerUpdate extends OtpState {
  final int secondsRemaining;
  OtpTimerUpdate(this.secondsRemaining);
}

class OtpExpired extends OtpState {}

class OtpResent extends OtpState {}

class OtpVerified extends OtpState {}

class OtpError extends OtpState {
  final String message;
  OtpError(this.message);
}
