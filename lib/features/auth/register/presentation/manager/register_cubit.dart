import 'package:bloc/bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:FreshBite/config/routes/app_routes.dart';
import 'package:FreshBite/core/enum/alert_enum.dart';
import 'package:FreshBite/core/validations/app_validation.dart';
import 'package:FreshBite/features/auth/register/domain/use_cases/register_uc.dart';
import 'package:FreshBite/features/home_layout/presentation/pages/home_layout.dart';
import 'package:FreshBite/generated/locale_keys.g.dart';
import 'package:meta/meta.dart';

import '../../../../../core/services/alert_service.dart';
import '../../../../../injection_container.dart';
import '../../domain/entities/user_entity.dart';

part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  final RegisterUseCase registerUseCase;

  RegisterCubit({required this.registerUseCase}) : super(RegisterInitial());

  /// Form Key
  final GlobalKey<FormState> formKey = GlobalKey<FormState>(debugLabel: 'registerFormKey');

  /// Controllers for text fields
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  /// Visibility for password fields
  bool isPasswordVisible = false;
  bool isConfirmPasswordVisible = false;

  /// Boolean to track form validity
  bool isFormValid = false;

  /// Toggle password visibility
  void togglePasswordVisibility() {
    isPasswordVisible = !isPasswordVisible;
    if (!isClosed) emit(RegisterPasswordVisibilityChanged());
    checkFormValidity();
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible = !isConfirmPasswordVisible;
    if (!isClosed) emit(RegisterConfirmPasswordVisibilityChanged());
    checkFormValidity();
  }

  /// Function to check individual validations
  bool _isFormValid() {
    return AppValidator.nameValidation(nameController.text) == null &&
        AppValidator.emailValidation(emailController.text) == null &&
        AppValidator.phoneValidation(phoneController.text) == null &&
        AppValidator.passwordValidation(passwordController.text) == null &&
        AppValidator.confirmPasswordValidation(
                confirmPasswordController.text, passwordController.text) ==
            null;
  }

  ///  Function to update form validation state
  void checkFormValidity() {
    isFormValid = _isFormValid();
    if (!isClosed) emit(RegisterFormChecked(isFormValid));
  }

  /// register the user
  Future<void> registerUser(BuildContext context) async {
    if (!isFormValid) return;

    if (!isClosed) emit(RegisterLoading());

    final registerParams = RegisterParams(
      name: nameController.text,
      email: emailController.text,
      phone: phoneController.text,
      password: passwordController.text,
    );

    try {
      final registerResponse = await registerUseCase(registerParams);

      if (!isClosed) emit(RegisterSuccess(registerResponse));
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const HomeLayout()),
        (route) => false,
      );
    } catch (error) {
      if (!isClosed) emit(RegisterFailure(error.toString()));
      Fluttertoast.showToast(
          msg: error.toString(),
          toastLength: Toast.LENGTH_LONG,
          gravity: ToastGravity.BOTTOM,
          timeInSecForIosWeb: 1,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16.0
      );
      checkFormValidity();
      rethrow;
    }
  }

  @override
  Future<void> close() {
    /// Dispose controllers when closing the cubit
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    return super.close();
  }
}
