import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:freshBakes/core/utils/app_colors.dart';
import 'package:freshBakes/gen/assets.gen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddressAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback? onBackPressed;
  final VoidCallback? onAddPressed;

  const AddressAppBar({
    Key? key,
    required this.title,
    this.onBackPressed,
    this.onAddPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      surfaceTintColor: Colors.transparent,
      automaticallyImplyLeading: false,
      backgroundColor: Colors.transparent,
      elevation: 0,centerTitle: true,
      titleSpacing: 0, // to align leading and title nicely
      title: Row(
        children: [
          GestureDetector(
            onTap: onBackPressed ?? () => Navigator.pop(context),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: CircleAvatar(
                radius: 18.w,
                backgroundColor: Colors.transparent,
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.stroke, width: 0.5),
                  ),
                  child: Center(
                    child:  EasyLocalization.of(context)!.locale.languageCode == 'ar' ?     Assets.icons.backIcon.svg(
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
          Expanded(
            child: Text(
              title,
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                fontWeight: FontWeight.w700,
                fontSize: 20.sp,
              ),
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: Icon(
            Icons.add,
            size: 25.w,
            color: AppColors.mainColor,
          ),
          onPressed: onAddPressed,
        ),
      ],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(70.h);
}
