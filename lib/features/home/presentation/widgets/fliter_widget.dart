// lib/features/home/presentation/widgets/fliter_widget.dart
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:FreshBite/core/utils/app_colors.dart';
import 'package:FreshBite/features/home/presentation/manager/home_cubit.dart';
import 'package:FreshBite/features/home/domain/entities/category_entity.dart';

class CategoryFilter extends StatelessWidget {
  final ScrollController scrollController;
  final Map<int?, GlobalKey> buttonKeys;

  const CategoryFilter({
    super.key,
    required this.scrollController,
    required this.buttonKeys,
  });

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<HomeCubit>();


    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (p, c) =>
      c is HomeLoading || c is HomeProductsLoading || c is HomeProductUpdated || c is HomeLoaded || c is HomeError,
      builder: (context, state) {
        final List<CategoryEntityProduct> categories = cubit.categories;
        final selectedId =
        state is HomeLoaded ? state.selectedCategoryId
            : state is HomeProductsLoading ? state.selectedCategoryId
            : cubit.selectedCategoryId;

        if (state is HomeLoading && categories.isEmpty) {
          return const _FilterSkeleton();
        }
        if (categories.isEmpty) {
          cubit.fetchCategories();
          return const _FilterSkeleton();
        }

        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 10.0),
          child: SingleChildScrollView(
            controller: scrollController,
            scrollDirection: Axis.horizontal,
            child: Row(
              children: categories.map((c) {
                final iconUrl = (c is dynamic && (c as dynamic).icon != null)
                    ? (c as dynamic).icon as String
                    : '';
                final isSelected = selectedId == c.id;

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                  child: CategoryButton(
                    key: buttonKeys[c.id],
                    title: c.name,
                    imageUrl: iconUrl,
                    isSelected: isSelected,
                    onTap: () {
                      // Instant selection + loader via cubit
                      context.read<HomeCubit>().selectCategory2(c.id);
                    },
                  ),
                );
              }).toList(),
            ),
          ),
        );
      },
    );
  }
}

class CategoryButton extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;
  final String imageUrl;

  const CategoryButton({
    super.key,
    required this.title,
    required this.isSelected,
    required this.onTap,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    const double avatarSize = 24.0;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.backgroundContainer : AppColors.dividerColor,
          borderRadius: BorderRadius.circular(20.0),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _CircularNetworkImage(url: imageUrl, size: avatarSize),
            const SizedBox(width: 8.0),
            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: isSelected ? AppColors.selectedColor : AppColors.mainTextColor,
                fontWeight: FontWeight.bold,
                fontSize: 12.0,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CircularNetworkImage extends StatelessWidget {
  final String url;
  final double size;

  const _CircularNetworkImage({required this.url, required this.size});

  @override
  Widget build(BuildContext context) {
    final hasUrl = url.isNotEmpty;

    return ClipOval(
      child: SizedBox(
        width: size,
        height: size,
        child: hasUrl
            ? CachedNetworkImage(
          imageUrl: url,
          fit: BoxFit.cover,
          placeholder: (context, _) => const Center(
            child: SizedBox(
              width: 14,
              height: 14,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          ),
          errorWidget: (context, _, __) => const _CircleFallback(),
        )
            : const _CircleFallback(),
      ),
    );
  }
}

class _CircleFallback extends StatelessWidget {
  const _CircleFallback();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black12,
      alignment: Alignment.center,
      child: const Icon(Icons.image_not_supported_outlined, size: 14, color: Colors.black38),
    );
  }
}

class _FilterSkeleton extends StatelessWidget {
  const _FilterSkeleton();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 54,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        scrollDirection: Axis.horizontal,
        itemBuilder: (_, __) => Container(
          width: 110,
          decoration: BoxDecoration(
            color: Colors.black12,
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemCount: 6,
      ),
    );
  }
}
