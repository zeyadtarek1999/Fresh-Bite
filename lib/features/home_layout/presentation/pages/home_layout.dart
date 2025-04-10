import 'package:freshBakes/features/home/presentation/manager/home_cubit.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freshBakes/core/utils/app_colors.dart';
import 'package:freshBakes/features/home_layout/presentation/manager/home_layout_cubit.dart';
import 'package:freshBakes/gen/assets.gen.dart';
import 'package:freshBakes/gen/fonts.gen.dart';
import 'package:freshBakes/generated/locale_keys.g.dart';
import 'package:freshBakes/injection_container.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:badges/badges.dart' as badges;

class HomeLayout extends StatelessWidget {
  const HomeLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => getIt<HomeLayoutCubit>(),
      child: BlocBuilder<HomeCubit, HomeState>(
  builder: (context, state) {
    return BlocBuilder<HomeLayoutCubit, HomeLayoutState>(
        builder: (BuildContext context, HomeLayoutState state) {
          final HomeLayoutCubit cubit = context.read<HomeLayoutCubit>();

          return Scaffold(
            backgroundColor: AppColors.white,
            body: cubit.screens[cubit.currentIndex],
            bottomNavigationBar: BottomNavigationBar(
              backgroundColor: AppColors.white,
              currentIndex: cubit.currentIndex,
              onTap: (int index) => cubit.changeTab(index),
              selectedItemColor: AppColors.mainColor,
              unselectedItemColor: AppColors.mainTextColor,
              showUnselectedLabels: true,
              type: BottomNavigationBarType.fixed,
              selectedLabelStyle: TextStyle(
                fontFamily: FontFamily.alexandria,
                fontSize: 12.sp,
                fontWeight: FontWeight.w300,
                color: AppColors.mainColor,
              ),
              unselectedLabelStyle: TextStyle(
                fontFamily: FontFamily.alexandria,
                fontSize: 12.sp,
                fontWeight: FontWeight.w300,
                color: AppColors.mainTextColor,
              ),
              items: <BottomNavigationBarItem>[
                BottomNavigationBarItem(
                  icon: _buildNavIcon(
                      Assets.icons.homeIcon2.svg(), cubit.currentIndex == 0),
                  label: LocaleKeys.home.tr(),
                ),
                BottomNavigationBarItem(
                  icon: badges.Badge(
                    showBadge: getIt<HomeCubit>().badgeCount > 0, // Only show the badge if the count is greater than 0
                    badgeContent: Text(
                      getIt<HomeCubit>().badgeCount > 100
                          ? "99+" // Display "99+" if the count exceeds 100
                          : getIt<HomeCubit>().badgeCount.toString(), // Otherwise, show the count
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Colors.white, // Badge content color
                        fontSize: 10.sp, // Adjust the font size to make it smaller
                      ),
                    ),
                    child: _buildNavIcon(
                      Assets.icons.cartIcon.svg(),
                      cubit.currentIndex == 1,
                    ),
                  ),
                  label: LocaleKeys.cart.tr(),
                )

                ,

                BottomNavigationBarItem(
                  icon: _buildNavIcon(
                      Assets.icons.ordersIcon.svg(), cubit.currentIndex == 2),
                  label: LocaleKeys.orders.tr(),
                ),
                BottomNavigationBarItem(
                  icon: _buildNavIcon(
                      Assets.icons.profileIcon.svg(), cubit.currentIndex == 3),
                  label: LocaleKeys.profile.tr(),
                ),
              ],
            ),
          );
        },
      );
  },
),
    );
  }

  Widget _buildNavIcon(Widget icon, bool isActive) {
    return ColorFiltered(
      colorFilter: ColorFilter.mode(
        isActive ? AppColors.mainColor : AppColors.mainTextColor,
        BlendMode.srcIn,
      ),
      child: icon,
    );
  }
}
