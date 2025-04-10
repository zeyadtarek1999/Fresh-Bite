import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freshBakes/config/routes/app_routes.dart';
import 'package:freshBakes/core/utils/app_colors.dart';
import 'package:freshBakes/features/on_boarding/presentation/manager/on_boarding_cubit.dart';
import 'package:freshBakes/gen/assets.gen.dart';
import 'package:freshBakes/generated/locale_keys.g.dart';
import 'package:freshBakes/injection_container.dart';
import 'package:freshBakes/shared_widgets/buttons/elevated_btn_widget.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OnBoardingScreen extends StatefulWidget {
  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  @override
  void initState() {

    getIt<OnBoardingCubit>().checkIfLoggedIn(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<OnBoardingCubit>(),
      child: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: Assets.images.onboarding.provider(),
              fit: BoxFit.cover,
            ),
          ),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 80.h),
            color: Colors.black.withOpacity(0.5),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'فريش بايت',
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                        color: AppColors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 56.sp,
                      ),
                ),
                SizedBox(height: 10.h),
                Text(
                  'Fresh Bite',
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                        color: AppColors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 56.sp,
                      ),
                ),
                Spacer(),

          CustomElevatedButtonWidget(
            btnWidth: double.infinity,
            btnHeight: 55.h,
            text: LocaleKeys.login.tr(),
            onPressed: () =>
                Navigator.pushNamed(context, AppRoutes.signInScreen),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.mainColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30.r),
              ),
            ),
            textStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: AppColors.white,
                fontSize: 16.sp,
                fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 15.h),
          CustomElevatedButtonWidget(
            btnWidth: double.infinity,
            btnHeight: 55.h,
            text: LocaleKeys.createAccount.tr(),
            onPressed: () =>
                Navigator.pushNamed(context, AppRoutes.registerScreen),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30.r),
              ),
            ),
            textStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: AppColors.secondColor,
                fontSize: 16.sp,
                fontWeight: FontWeight.w600),
          ),

          SizedBox(height: 30.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
