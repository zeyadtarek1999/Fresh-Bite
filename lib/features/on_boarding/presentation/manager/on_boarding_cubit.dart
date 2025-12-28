import 'dart:developer';

import  'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:FreshBite/core/app_constants/local_cache_keys.dart';
import 'package:FreshBite/core/helpers/shared_prefrences.dart';

import 'package:FreshBite/injection_container.dart';
import 'package:meta/meta.dart';

import '../../../home_layout/presentation/pages/home_layout.dart';

part 'on_boarding_state.dart';

class OnBoardingCubit extends Cubit<OnBoardingState> {
  OnBoardingCubit() : super(OnBoardingInitial());

  void goToLogin() {
    if (!isClosed) emit(OnBoardingLoginState());
  }


  ///  Check if user already logged in
  void checkIfLoggedIn(BuildContext context) async {
    final cache = getIt<CacheHelper>();
    final token =  await cache.getData(key: AppLocalCacheKey.token);

    log('[OnBoarding] Checking login status...');

    if (token != null) {
      log('[OnBoarding] Token found: $token');
      log('[OnBoarding] Navigating to HomeLayout...');

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => HomeLayout()),
            (route) => false,
      );

      if (!isClosed) emit(OnBoardingGoToHomeState());
    } else {
      log('[OnBoarding] No token found. Stay in OnBoarding.');
    }
  }

}
