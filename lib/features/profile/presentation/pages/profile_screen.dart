import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:FreshBite/config/routes/app_routes.dart';
import 'package:FreshBite/core/services/url_launcher_service.dart';
import 'package:FreshBite/core/utils/app_colors.dart';
import 'package:FreshBite/gen/assets.gen.dart';
import 'package:FreshBite/generated/locale_keys.g.dart';
import 'package:FreshBite/injection_container.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:easy_localization/easy_localization.dart';

import '../../../home/presentation/manager/home_cubit.dart';
import '../../../home_layout/presentation/manager/home_layout_cubit.dart';
import '../manager/profile_cubit.dart';
import '../../../../shared_widgets/custom_app_bar/custom_app_bar.dart';
import '../../../../shared_widgets/buttons/outline_btn_widget.dart';
import '../widgets/call_center_pop_up.dart';
import '../widgets/language_change_pop_up.dart';

class ProfileScreen extends StatelessWidget {
  final UrlLauncherService _urlLauncherService = getIt<UrlLauncherService>();

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        context.read<HomeLayoutCubit>().goToHome();
        return false;
      },
      child:  BlocBuilder<ProfileCubit, ProfileState>(
        buildWhen: (_, __) => true,
        builder: (context, state) {
          final currentLocale = EasyLocalization.of(context)!.locale;

          return Scaffold(
        appBar: CustomAppBar(
          title: LocaleKeys.profile.tr(),
          onBackPressed: () => context.read<HomeLayoutCubit>().goToHome(),
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 0.w, vertical: 20.h),
          child: Column(
            children: [
              Expanded(
                child: ListView.separated(                key: ValueKey(currentLocale),

                  itemCount: 4,
                  separatorBuilder: (_, __) => Divider(
                    height: 1,
                    thickness: 0.8,
                    color: AppColors.hintColor,
                    indent: 16.w,
                    endIndent: 16.w,
                  ),
                  itemBuilder: (BuildContext context, int index) {
                    final List<ProfileOption> options = [
                      ProfileOption(title: LocaleKeys.personalInfo.tr(), onTap: () {
                        Navigator.pushNamed(context, AppRoutes.editProfileScreen);
                      }),
                      ProfileOption(
                        title: LocaleKeys.savedAddresses.tr(),
                        onTap: () {
                          Navigator.pushNamed(context, AppRoutes.addressScreen);
                        },
                      ),
                      ProfileOption(
                        title: LocaleKeys.customerService.tr(),
                        onTap: () {
                          // Get customer service number from settings
                          final homeCubit = context.read<HomeCubit>();
                          final customerServiceNumber = homeCubit.settingsEntity?.customerServiceNumber ?? "01227165958";
                          
                          showDialog(
                            context: context,
                            builder: (context) {
                              return CallCenterPopup(
                                onContinue: () {
                                  Navigator.pop(context);
                                  _urlLauncherService.launchPhoneCall("+20 $customerServiceNumber");
                                },
                                onCancel: () {
                                  Navigator.pop(context);
                                },
                              );
                            },
                          );
                        },
                      ),
                      ProfileOption(
                        title: LocaleKeys.language.tr(),
                        onTap: () {
                          showDialog(
                            context: context,
                            builder: (context) {
                              return LanguageChangePopup(
                                onArabicSelected: () {
                                  Navigator.pop(context);
                                  print('Arabic selected');
                                },
                                onEnglishSelected: () {
                                  Navigator.pop(context);
                                  print('English selected');
                                },
                              );
                            },
                          );
                        },
                      ),
                    ];

                    final ProfileOption item = options[index];

                    return InkWell(
                      onTap: item.onTap,
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              item.title,
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w500,
                                color: AppColors.mainTextColor,
                                fontSize: 14.sp,
                              ),
                            ),
                            EasyLocalization.of(context)!.locale.languageCode == 'ar' ?     Assets.icons.arrowFront.svg(
                              width: 13.w,
                              height: 13.w,
                            ) :        Assets.icons.backIcon.svg(
                              width: 13.w,
                              height: 13.w,
                             )   ,                            ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: CustomOutlineButtonWidget(
                  btnWidth: double.infinity,
                  btnHeight: 50.h,
                  text: LocaleKeys.logout.tr(),
                  onPressed: () => getIt<ProfileCubit>().logout(context),
                ),
              ),
            ],
          ),
        ),
      );
      },
    ),
    );
  }
}

class ProfileOption {
  final String title;
  final VoidCallback onTap;

  ProfileOption({required this.title, required this.onTap});
}
