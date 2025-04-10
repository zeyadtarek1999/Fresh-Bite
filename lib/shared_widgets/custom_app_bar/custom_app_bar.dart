import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:freshBakes/core/utils/app_colors.dart';
import 'package:freshBakes/gen/assets.gen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback? onBackPressed;

  const CustomAppBar({Key? key, required this.title, this.onBackPressed}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      surfaceTintColor: Colors.transparent,
      automaticallyImplyLeading: false,
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      title: Container(
        padding: EdgeInsets.symmetric(horizontal: 32.w),
        child: Text(
          title,
          style: Theme.of(context).textTheme.headlineLarge?.copyWith(
            fontWeight: FontWeight.w700,
            fontSize: 20.sp,
          ),
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
          textAlign: TextAlign.center,
        ),
      ),
      leading: Padding(
        padding: EdgeInsets.all(10.0.w),
        child: GestureDetector(
          onTap: onBackPressed ?? () => Navigator.pop(context),
          child: CircleAvatar(
            radius: 18.w,
            backgroundColor: Colors.transparent,
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.stroke, width: 0.5),
              ),
              child: Center(
                child: EasyLocalization.of(context)!.locale.languageCode == 'ar' ?     Assets.icons.backIcon.svg(
                  width: 13.w,
                  height: 13.w,
                ) :        Assets.icons.arrowFront.svg(
                  width: 13.w,
                  height: 13.w,
                )   ,
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(70.h);
}
