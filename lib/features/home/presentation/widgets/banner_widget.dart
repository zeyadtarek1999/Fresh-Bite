import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freshBakes/features/home/presentation/manager/home_cubit.dart';
import 'package:freshBakes/features/home/presentation/widgets/skeleton_banner_widget.dart';
import 'package:freshBakes/generated/locale_keys.g.dart';
import 'package:freshBakes/injection_container.dart';
import 'package:freshBakes/shared_widgets/cached_network_image_widget.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BannerWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        return (state is HomeLoading || getIt<HomeCubit>().settingsEntity == null)
            ? SkeletonBannerWidget()
            : getIt<HomeCubit>().settingsEntity == null
            ? Center(child: Text(LocaleKeys.noBanner.tr())
        )
            : ClipRRect(
          borderRadius: BorderRadius.circular(10.r),
          child: CachedNetworkImageWidget(
            url: getIt<HomeCubit>().settingsEntity!.bannerImage ??
                '', // Safe null check for bannerImage
            width: double.infinity,
            height: 150.h,
            radius: 10,
          ),
        );
      },
    );
  }
}
