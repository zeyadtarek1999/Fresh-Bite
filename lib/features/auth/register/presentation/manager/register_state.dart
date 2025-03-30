part of 'register_cubit.dart';

@immutable
abstract class RegisterState {}

class RegisterInitial extends RegisterState {}

class RegisterPasswordVisibilityChanged extends RegisterState {}

class RegisterConfirmPasswordVisibilityChanged extends RegisterState {}

class RegisterFormChecked extends RegisterState {
  final bool isValid;

  RegisterFormChecked(this.isValid);
}

class RegisterLoading extends RegisterState {}

class RegisterSuccess extends RegisterState {
  final RegisterResponseEntity registerResponse;

  RegisterSuccess(this.registerResponse);
}

class RegisterFailure extends RegisterState {
  final String errorMessage;

  RegisterFailure(this.errorMessage);
}
