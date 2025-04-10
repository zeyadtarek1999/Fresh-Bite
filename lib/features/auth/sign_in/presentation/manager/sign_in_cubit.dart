import 'package:bloc/bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:freshBakes/app.dart';
import 'package:freshBakes/core/enum/alert_enum.dart';
import 'package:freshBakes/features/auth/sign_in/domain/entities/login_entity.dart';
import 'package:freshBakes/features/auth/sign_in/domain/use_cases/login_uc.dart';
import 'package:freshBakes/features/home_layout/presentation/pages/home_layout.dart';
import 'package:freshBakes/generated/locale_keys.g.dart';
import 'package:freshBakes/injection_container.dart';
import 'package:meta/meta.dart';

import '../../../../../core/services/alert_service.dart';

part 'sign_in_state.dart';

class SignInCubit extends Cubit<SignInState> {
  SignInCubit(this.loginUseCase) : super(SignInInitial());

  final LoginUseCase loginUseCase;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool isPasswordVisible = false;

  void togglePasswordVisibility() {
    isPasswordVisible = !isPasswordVisible;
    emit(SignInPasswordVisibilityChanged(isPasswordVisible));
    checkFormValidity();

  }

  void checkFormValidity() {
    final isValid = formKey.currentState?.validate() ?? false;
    emit(SignInFormChecked(isValid));
  }

  Future<void> signIn(BuildContext context) async {
    if (!formKey.currentState!.validate()) {
      checkFormValidity();
      return;
    }

    emit(SignInLoading());

    try {
      final params = LoginParams(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      final LoginEntity user = await loginUseCase(params);

      debugPrint(' Logged in as: ${user.name} - Token: ${user.token}');

      emit(SignInSuccess(user));
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const HomeLayout()),
        (route) => false,
      );
    } catch (e) {
      debugPrint('❌ Login Error: $e');
      emit(SignInError(e.toString()));
      Fluttertoast.showToast(
          msg: e.toString(),
          toastLength: Toast.LENGTH_LONG,
          gravity: ToastGravity.BOTTOM,
          timeInSecForIosWeb: 1,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16.0
      );

    }
    checkFormValidity();

  }
}
