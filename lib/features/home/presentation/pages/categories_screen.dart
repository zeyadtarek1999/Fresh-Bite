// lib/features/home/presentation/pages/categories_screen.dart
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';

import '../../domain/entities/category_entity.dart';
import '../manager/home_cubit.dart';
import 'package:FreshBite/generated/locale_keys.g.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  const CustomAppBar({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title),
      centerTitle: true,
      backgroundColor: Colors.white,
      elevation: 0,
      foregroundColor: Colors.black,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class CategoryScreen extends StatelessWidget {
  CategoryScreen({super.key});

  final List<Color> cardColors = const [
    Color(0xFFF0EBE1),
    Color(0xFFE2F4FF),
    Color(0xFFFDF7E4),
    Color(0xFFFCE4EC),
    Color(0xFFE8F5E9),
    Color(0xFFE1F5FE),
  ];
  final Random _random = Random();

  Color _getRandomColor() => cardColors[_random.nextInt(cardColors.length)];

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<HomeCubit>();

    return Scaffold(
      appBar: CustomAppBar(title: LocaleKeys.categoryTitle.tr()),
      body: BlocBuilder<HomeCubit, HomeState>(
        buildWhen: (p, c) => c is HomeLoading || c is HomeProductUpdated || c is HomeLoaded || c is HomeError,
        builder: (context, state) {
          final List<CategoryEntityProduct> categories = cubit.categories;

          // If categories are not loaded yet, trigger fetch and show progress
          if (categories.isEmpty && state is HomeLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (categories.isEmpty) {
            // Attempt to fetch once if empty and not loading
            cubit.fetchCategories();
            return const Center(child: CircularProgressIndicator());
          }

          return Padding(
            padding: EdgeInsets.all(10.w),
            child: GridView.builder(
              itemCount: categories.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 16.w,
                mainAxisSpacing: 16.h,
                childAspectRatio: 1 / 1.4,
              ),
              itemBuilder: (context, index) {
                final category = categories[index];
                return GestureDetector(
                  onTap: () {
                    cubit.selectCategory2(category.id);
                    Navigator.pop(context);
                  },
                  child: CategoryCard(
                    title: category.name,
                    imageUrl: (category is dynamic && (category as dynamic).image != null)
                        ? (category as dynamic).image as String
                        : '', // Entity may extend model: prefer image if present
                    backgroundColor: _getRandomColor(),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class CategoryCard extends StatelessWidget {
  final String title;
  final String imageUrl;
  final Color backgroundColor;

  const CategoryCard({
    super.key,
    required this.title,
    required this.imageUrl,
    required this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final hasImage = imageUrl.isNotEmpty;

    return Container(
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20.0),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 8.w),
            child: Text(
              title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w600,
                fontSize: 13.sp,
              ),
            ),
          ),
          Expanded(
            child: Align(
              alignment: Alignment.bottomRight,
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(20.0),
                  bottomRight: Radius.circular(20.0),
                ),
                child: hasImage
                    ? CachedNetworkImage(
                  imageUrl: imageUrl,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: double.infinity,
                  placeholder: (context, url) => const Center(
                    child: SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  ),
                  errorWidget: (context, url, error) => const _ImageFallback(),
                )
                    : const _ImageFallback(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ImageFallback extends StatelessWidget {
  const _ImageFallback();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white.withOpacity(0.6),
      alignment: Alignment.center,
      child: Icon(
        Icons.image_not_supported_outlined,
        color: Colors.black.withOpacity(0.35),
        size: 28,
      ),
    );
  }
}
