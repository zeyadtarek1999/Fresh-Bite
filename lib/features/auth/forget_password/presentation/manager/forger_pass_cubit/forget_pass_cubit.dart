import 'package:bloc/bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:meta/meta.dart';

import '../../../../../../config/routes/app_routes.dart';
import '../../../../../../core/enum/alert_enum.dart';
import '../../../../../../core/services/alert_service.dart';
import '../../../../../../core/error/exceptions.dart';
import '../../../../../../generated/locale_keys.g.dart';
import '../../../../../../injection_container.dart';
import '../../../domain/use_cases/forget_pass_uc.dart';
import '../../../domain/use_cases/reset_pass_uc.dart';
import '../../widgets/otp_pop_up_widget.dart';

part 'forget_pass_state.dart';

class ForgetPassCubit extends Cubit<ForgetPassState> {
  final ForgetPasswordUseCase forgetPasswordUseCase;
  final ResetPasswordUseCase resetPasswordUseCase;

  ForgetPassCubit({
    required this.forgetPasswordUseCase,
    required this.resetPasswordUseCase,
  }) : super(ForgetPassInitial());

  final GlobalKey<FormState> formKey = GlobalKey<FormState>(debugLabel: 'forgetPassFormKey');
  final changeFormKey = GlobalKey<FormState>(debugLabel: 'changePassFormKey');
  final TextEditingController emailController = TextEditingController();
  final TextEditingController otpController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  bool isPasswordVisible = false;
  bool isConfirmPasswordVisible = false;
  bool isFormValid = false;

  /// Toggle password visibility
  void togglePasswordVisibility() {
    isPasswordVisible = !isPasswordVisible;
    if (!isClosed) emit(ForgetPassPasswordVisibilityChanged(isPasswordVisible));
    checkFormValidity();
  }

  /// Toggle confirm password visibility
  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible = !isConfirmPasswordVisible;
    if (!isClosed) emit(ForgetPassConfirmPasswordVisibilityChanged(isConfirmPasswordVisible));
    checkFormValidity();
  }

  /// Check the form validity
  void checkFormValidity() {
    final valid = formKey.currentState?.validate() ?? false;
    isFormValid = valid;
    if (!isClosed) emit(ForgetPassFormChecked(isFormValid));
  }

  bool isChangeValid =false;
  void checkFormChangeValidity() {
    isChangeValid = changeFormKey.currentState?.validate() ?? false;
    if (!isClosed) emit(ForgetPassFormChecked(isChangeValid));
  }

  /// Send the reset link via email and trigger OTP flow
  Future<void> sendResetLink(BuildContext context) async {
    if (!formKey.currentState!.validate()) {
      checkFormValidity();
      return;
    }

    if (!isClosed) emit(ForgetPassLoading());

    try {
      await forgetPasswordUseCase.forgetPassword(emailController.text);
      if (!isClosed) emit(ForgetPassSuccess());

      await showDialog(
        context: context, barrierDismissible: false,
        builder: (context) => OtpPopup(
          email: emailController.text,
          onSubmit: () {
            Navigator.pushNamed(context, AppRoutes.changePassScreen);
          },
        ),
      );

      emailController.clear();
      isFormValid = false;
      if (!isClosed) emit(ForgetPassFormChecked(false));
    } catch (e) {
      String errorMessage = _extractErrorMessage(e);
      
      if (!isClosed) emit(ForgetPassError(errorMessage));
      
      if (context.mounted) {
        getIt<AlertService>().showAlert(
          context: context,
          title: LocaleKeys.error.tr(),
          subtitle: errorMessage,
          status: AlertStatus.error,
        );
      }
    }
  }
  /// Reset the password
  Future<void> resetPassword(BuildContext context, String otp) async {
    final email = emailController.text;
    final newPassword = passwordController.text;
    
    if (newPassword != confirmPasswordController.text) {
      /// Show error alert for mismatched passwords
      if (context.mounted) {
        getIt<AlertService>().showAlert(
          context: context,
          title: LocaleKeys.error.tr(),
          subtitle: LocaleKeys.passwordMismatch.tr(),
          status: AlertStatus.error,
        );
      }
      return;
    }

    if (!isClosed) emit(ChangePassLoading());

    try {
      await resetPasswordUseCase.execute(email, otp, newPassword);

      // Clear form data first to release the GlobalKey
      passwordController.clear();
      confirmPasswordController.clear();
      emailController.clear();
      
      if (!isClosed) emit(ChangePassSuccess());

      // Show success toast
      if (context.mounted) {
        Fluttertoast.showToast(
          msg: LocaleKeys.passwordChangedSuccess.tr(),
          toastLength: Toast.LENGTH_LONG,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.green,
          textColor: Colors.white,
        );

        // Navigate after ensuring the current frame is complete
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (context.mounted) {
            Navigator.of(context).pushNamedAndRemoveUntil(
              AppRoutes.signInScreen,
              (route) => false,
            );
          }
        });
      }
    } catch (e) {
      final errorMessage = _extractErrorMessage(e);
      if (!isClosed) emit(ChangePassError(errorMessage));
      
      if (context.mounted) {
        getIt<AlertService>().showAlert(
          context: context,
          title: LocaleKeys.error.tr(),
          subtitle: errorMessage,
          status: AlertStatus.error,
        );
      }
    }
  }


  /// Extract user-friendly error message from exception
  String _extractErrorMessage(dynamic e) {
    String errorMessage;
    
    // Handle ServerException directly
    if (e is ServerException) {
      errorMessage = e.message;
    } else {
      errorMessage = e.toString();
    }
    
    final errorString = errorMessage.toLowerCase();
    
    // Check for SMTP or email service errors
    if (errorString.contains('smtp') || 
        errorString.contains('failed to send email') ||
        errorString.contains('failed to authenticate on smtp') ||
        errorString.contains('email service') ||
        errorString.contains('authenticator')) {
      return LocaleKeys.emailServiceError.tr();
    }
    
    // Check for invalid or not registered email
    if (errorString.contains('not found') || 
        errorString.contains('not registered') ||
        errorString.contains('invalid email') ||
        errorString.contains('email is not valid')) {
      return LocaleKeys.invalidEmail.tr();
    }
    
    // Check for network errors
    if (errorString.contains('connection timeout') ||
        errorString.contains('send timeout') ||
        errorString.contains('receive timeout')) {
      return LocaleKeys.errorTryAgainGeneric.tr();
    }
    
    if (errorString.contains('no internet connection') ||
        errorString.contains('connection error')) {
      return LocaleKeys.noInternetConnection.tr();
    }
    
    // Check for server errors
    if (errorString.contains('internal server error')) {
      return LocaleKeys.serverError.tr();
    }
    
    // Clean up the message
    String cleanMessage = errorMessage
        .replaceAll('Exception: ', '')
        .replaceAll('ServerException: ', '')
        .trim();
    
    // If message is too long or contains technical details, use generic message
    if (cleanMessage.length > 150 || 
        cleanMessage.contains('Failed to authenticate') ||
        cleanMessage.contains('authenticator') ||
        cleanMessage.contains('response code') ||
        cleanMessage.contains('5.7.8')) {
      return LocaleKeys.emailServiceError.tr();
    }
    
    return cleanMessage.isEmpty ? LocaleKeys.errorOccurred.tr() : cleanMessage;
  }

  /// Close the cubit and dispose resources
  @override
  Future<void> close() {
    // Safely dispose controllers
    try {
      otpController.dispose();
    } catch (_) {}
    try {
      emailController.dispose();
    } catch (_) {}
    try {
      passwordController.dispose();
    } catch (_) {}
    try {
      confirmPasswordController.dispose();
    } catch (_) {}
    return super.close();
  }
}
