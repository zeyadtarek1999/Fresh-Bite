import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:FreshBite/config/themes/app_theme.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:FreshBite/config/routes/app_routes.dart';
import 'dart:ui' as ui;

import 'core/utils/text_direction.dart';
import 'package:FreshBite/generated/locale_keys.g.dart';

/// Global navigator key
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: ui.TextDirection.ltr,
      child: ScreenUtilInit(
        designSize: const Size(375, 812),
        minTextAdapt: true,
        splitScreenMode: false,
        builder: (_, child) {
          return MaterialApp(
            theme: appTheme(),
            navigatorKey: navigatorKey,
            localizationsDelegates: context.localizationDelegates,
            supportedLocales: context.supportedLocales,
            locale: context.locale,
            debugShowCheckedModeBanner: false,
            title: 'Fresh Bite',
            initialRoute: AppRoutes.onBoardingScreen,
            routes: AppRoutes.routes,
            builder: (context, child) {
              return Directionality(
                textDirection: getTextDirection(context),
                child: child!, // Ensuring the child is non-null
              );
            },
          );
        },
      ),
    );
  }
}
