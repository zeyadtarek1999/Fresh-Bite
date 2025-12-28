// lib/features/home/presentation/widgets/banner_widget.dart
import 'package:FreshBite/features/home/presentation/widgets/skeleton_banner_widget.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../generated/locale_keys.g.dart';
import '../manager/home_cubit.dart';

class BannerWidget extends StatelessWidget {
  const BannerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (p, c) => true, // Rebuild on any state change to show shimmer properly
      builder: (context, state) {
        final cubit = context.read<HomeCubit>();
        final settings = cubit.settingsEntity;

        // Show shimmer loading when home is loading, initial state, or settings are not loaded yet
        if (state is HomeLoading || state is HomeInitial || settings == null) {
          return const SkeletonBannerWidget();
        }

        // Check banners after loading is complete
        final banners = settings?.bannerImages ?? const <String>[];
        
        // No banners case - show empty message only after loading is complete
        if (banners.isEmpty) {
          return Center(
            child: Text(
              LocaleKeys.noBanner.tr(),
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          );
        }

        return ClipRRect(
          borderRadius: BorderRadius.circular(10.r),
          child: CarouselSlider.builder(
            itemCount: banners.length,
            itemBuilder: (context, index, realIndex) {
              final url = banners[index];
              return _CachedRoundedImage(
                url: url,
                width: double.infinity,
                height: 150.h,
                radius: 12,
              );
            },
            options: CarouselOptions(
              autoPlay: true,
              enlargeCenterPage: true,
              aspectRatio: 2.0,
              viewportFraction: 0.84,
              autoPlayInterval: const Duration(seconds: 5),
              autoPlayAnimationDuration: const Duration(milliseconds: 800),
              enlargeFactor: 0.24,
            ),
          ),
        );
      },
    );
  }
}

class _CachedRoundedImage extends StatelessWidget {
  final String url;
  final double width;
  final double height;
  final double radius;

  const _CachedRoundedImage({
    required this.url,
    required this.width,
    required this.height,
    required this.radius,
  });

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: url,
      width: width,
      height: height,
      fit: BoxFit.cover,
      imageBuilder: (context, imageProvider) {
        return Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(radius),
            image: DecorationImage(
              image: imageProvider,
              fit: BoxFit.cover,
            ),
          ),
        );
      },
      placeholder: (context, url) => Skeletonizer(
        enabled: true,
        effect: ShimmerEffect(
          baseColor: Colors.grey.shade200,
          highlightColor: Colors.grey.shade50,
        ),
        child: Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            color: Colors.grey.shade300,
            borderRadius: BorderRadius.circular(radius),
          ),
        ),
      ),
      errorWidget: (context, url, error) => const Center(
        child: Icon(Icons.error_outline, color: Colors.redAccent),
      ),
    );
  }
}
