part of 'sign_in_cubit.dart';

@immutable
abstract class SignInState {}

class SignInInitial extends SignInState {}

class SignInFormChecked extends SignInState {
  final bool isValid;
  SignInFormChecked(this.isValid);
}

class SignInPasswordVisibilityChanged extends SignInState {
  final bool isPasswordVisible;
  SignInPasswordVisibilityChanged(this.isPasswordVisible);
}

class SignInLoading extends SignInState {}

class SignInSuccess extends SignInState {
  final LoginEntity user;
  SignInSuccess(this.user);
}

class SignInError extends SignInState {
  final String message;
  SignInError(this.message);
}
