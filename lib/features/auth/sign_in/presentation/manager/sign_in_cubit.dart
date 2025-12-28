import 'package:bloc/bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:FreshBite/app.dart';
import 'package:FreshBite/core/app_constants/local_cache_keys.dart';
import 'package:FreshBite/core/enum/alert_enum.dart';
import 'package:FreshBite/core/helpers/shared_prefrences.dart';
import 'package:FreshBite/features/auth/sign_in/domain/entities/login_entity.dart';
import 'package:FreshBite/features/auth/sign_in/domain/use_cases/login_uc.dart';
import 'package:FreshBite/features/home_layout/presentation/pages/home_layout.dart';
import 'package:FreshBite/generated/locale_keys.g.dart';
import 'package:FreshBite/injection_container.dart';
import 'package:meta/meta.dart';

import '../../../../../core/services/alert_service.dart';

part 'sign_in_state.dart';

class SignInCubit extends Cubit<SignInState> {
  SignInCubit(this.loginUseCase) : super(SignInInitial());

  final LoginUseCase loginUseCase;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>(debugLabel: 'signInFormKey');
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool isPasswordVisible = false;

  void togglePasswordVisibility() {
    isPasswordVisible = !isPasswordVisible;
    if (!isClosed) emit(SignInPasswordVisibilityChanged(isPasswordVisible));
    checkFormValidity();

  }

  void checkFormValidity() {
    final isValid = formKey.currentState?.validate() ?? false;
    if (!isClosed) emit(SignInFormChecked(isValid));
  }

  Future<void> signIn(BuildContext context) async {
    if (!formKey.currentState!.validate()) {
      checkFormValidity();
      return;
    }

    if (!isClosed) emit(SignInLoading());

    try {
      final params = LoginParams(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      final LoginEntity user = await loginUseCase(params);

      debugPrint(' Logged in as: ${user.name} - Token: ${user.token} - Role: ${user.role}');

      // Check if role is not 'client'
      if (user.role.toLowerCase() != 'client') {
        // Clear any saved token/data
        final cache = getIt<CacheHelper>();
        await cache.removeData(key: AppLocalCacheKey.token);
        await cache.removeData(key: AppLocalCacheKey.role);
        await cache.removeData(key: AppLocalCacheKey.userId);

        final errorMessage = LocaleKeys.loginRoleError.tr();
        if (!isClosed) emit(SignInError(errorMessage));
        
        if (context.mounted) {
          getIt<AlertService>().showAlert(
            context: context,
            title: LocaleKeys.error.tr(),
            subtitle: errorMessage,
            status: AlertStatus.error,
          );
        }
        return;
      }

      if (!isClosed) emit(SignInSuccess(user));
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const HomeLayout()),
        (route) => false,
      );
    } catch (e) {
      debugPrint('❌ Login Error: $e');
      if (!isClosed) emit(SignInError(e.toString()));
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
