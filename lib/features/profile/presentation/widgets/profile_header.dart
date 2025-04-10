import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freshBakes/gen/assets.gen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:freshBakes/core/utils/app_colors.dart';
import 'package:freshBakes/shared_widgets/cached_network_image_widget.dart';
import 'package:freshBakes/features/profile/presentation/manager/profile_cubit.dart';

class ProfileHeader extends StatelessWidget {
  final String name;
  final String? imageUrl;

  const ProfileHeader({
    super.key,
    required this.name,
    this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        File? currentImage = context.read<ProfileCubit>().selectedImage;

        return Column(
          children: [
            Container(
              width: double.infinity,
              height: 200.h,
              decoration: BoxDecoration(
                color: AppColors.mainColor,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Background Image
                  Positioned.fill(
                    child: ClipRRect(
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(30),
                        bottomRight: Radius.circular(30),
                      ),
                      child: Image.asset(
                        'assets/images/profile_back_ground.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  // Profile Image
                  Positioned(
                    bottom: 50.h,
                    child: currentImage != null
                        ? CircleAvatar(
                      radius: 60.r,
                      backgroundImage: FileImage(currentImage),
                    )
                        : imageUrl != null && imageUrl!.isNotEmpty
                        ? CachedNetworkImageWidget(
                      url: imageUrl!,
                      height: 120.r,
                      width: 120.r,
                      radius: 60.r,
                    )
                        : CircleAvatar(
                      radius: 60.r,
                      backgroundImage:
                      const AssetImage('assets/images/defualt_profile.png'),
                    ),
                  ),

                  // Edit Icon Button
                  Positioned(
                    bottom: 45.h,
                    right: 140.w,
                    child: GestureDetector(
                      onTap: () {
                        context.read<ProfileCubit>().pickImageFromGallery();
                      },
                      child: CircleAvatar(
                        backgroundColor: Colors.white,
                        radius: 14.r,
                        child: Icon(
                          Icons.edit,
                          size: 16.sp,
                          color: AppColors.mainTextColor,
                        ),
                      ),
                    ),
                  ),

                  // Profile Name Text
                  Positioned(
                    bottom: 12.h,
                    child: Text(
                      name,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w700,
                        color: AppColors.white,
                      ),
                    ),
                  ),

                  // Back Button
                  Positioned(
                    top: 12.h,
                    left: 10.h,
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: CircleAvatar(
                        radius: 20.w,
                        backgroundColor: Colors.transparent,
                        child: Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: AppColors.white, width: 1),
                          ),
                          child: Center(
                            child: Assets.icons.backIcon.svg(
                              width: 15.w,
                              height: 15.w,
                              color: AppColors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
