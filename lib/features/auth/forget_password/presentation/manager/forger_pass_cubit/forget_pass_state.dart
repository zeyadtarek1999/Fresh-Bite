part of 'forget_pass_cubit.dart';

// forget_pass_state.dart
@immutable
abstract class ForgetPassState {}

class ForgetPassInitial extends ForgetPassState {}

class ForgetPassFormChecked extends ForgetPassState {
  final bool isValid;
  ForgetPassFormChecked(this.isValid);
}

class ForgetPassLoading extends ForgetPassState {}

class ForgetPassSuccess extends ForgetPassState {}

class ForgetPassError extends ForgetPassState {
  final String message;
  ForgetPassError(this.message);
}

class ForgetPassPasswordVisibilityChanged extends ForgetPassState {
  final bool isPasswordVisible;
  ForgetPassPasswordVisibilityChanged(this.isPasswordVisible);
}

class ForgetPassConfirmPasswordVisibilityChanged extends ForgetPassState {
  final bool isConfirmPasswordVisible;
  ForgetPassConfirmPasswordVisibilityChanged(this.isConfirmPasswordVisible);
}

class ChangePassLoading extends ForgetPassState {}

class ChangePassSuccess extends ForgetPassState {}

class ChangePassError extends ForgetPassState {
  final String message;
  ChangePassError(this.message);
}

class OtpLoading extends ForgetPassState {}

class OtpResent extends ForgetPassState {}

class OtpVerified extends ForgetPassState {}

class OtpExpired extends ForgetPassState {}

class OtpTimerUpdate extends ForgetPassState {
  final int remainingTime;
  OtpTimerUpdate(this.remainingTime);
}

class OtpError extends ForgetPassState {
  final String message;
  OtpError(this.message);
}
