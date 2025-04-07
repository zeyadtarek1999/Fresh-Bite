import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bakeHouse/core/utils/app_colors.dart';
import 'package:bakeHouse/features/home/domain/entities/products_entity.dart';
import 'package:bakeHouse/features/home/presentation/manager/home_cubit.dart';
import 'package:bakeHouse/features/home/presentation/widgets/banner_widget.dart';
import 'package:bakeHouse/features/home/presentation/widgets/category_title_widget.dart';
import 'package:bakeHouse/features/home/presentation/widgets/location_header_widget.dart';
import 'package:bakeHouse/features/home/presentation/widgets/product_grid_widget.dart';
import 'package:bakeHouse/features/home/presentation/widgets/product_skeletonizer_widget.dart';
import 'package:bakeHouse/features/home/presentation/widgets/skeleton_setting_text.dart';
import 'package:bakeHouse/generated/locale_keys.g.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bakeHouse/injection_container.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    final homeCubit = getIt<HomeCubit>();
    homeCubit.fetchSettings();
    homeCubit.checkRoleAndNavigate(context);

    homeCubit.fetchProducts();
    homeCubit.fetchUserAddresses(context);
    homeCubit.updateCartBadgeCount();
  }


  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (BuildContext context, HomeState state) {
        return Scaffold(
          body: SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    SizedBox(height: 20.h),
                    LocationHeader(),
                    SizedBox(height: 20.h),
                    BannerWidget(),
                    SizedBox(height: 15.h),

                    if (state is HomeLoading || getIt<HomeCubit>().settingsEntity == null)
                      SkeletonSettingText()
                    else
                      Text(
                        EasyLocalization.of(context)!.locale.languageCode == 'ar'
                            ? getIt<HomeCubit>().settingsEntity!.productListTextAr
                            : getIt<HomeCubit>().settingsEntity!.productListTextEn,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 12.sp,
                          color: AppColors.mainTextColor,
                          fontWeight: FontWeight.w300,
                        ),
                        textAlign: TextAlign.center,
                      ),

                    SizedBox(height: 15.h),
                    if (state is HomeLoading || state is HomeInitial)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ProductSkeleton(),
                          SizedBox(height: 10.h),
                        ],
                      )
                    else
                      Column(
                        children: [
                          _buildCategorySection(
                            context,
                            categoryIndex: 0,
                            categoryTitle: LocaleKeys.categories.tr(),
                          ),
                          SizedBox(height: 10.h),
                          _buildCategorySection(
                            context,
                            categoryIndex: 1,
                            categoryTitle: LocaleKeys.availableTuesdayOnly.tr(),
                          ),
                        ],
                      ),


                    SizedBox(height: 15.h),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildCategorySection(BuildContext context, {required int categoryIndex, required String categoryTitle}) {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (HomeState prev, HomeState curr) => curr is HomeLoading || curr is HomeLoaded,
      builder: (BuildContext context, HomeState state) {
        final List<CategoryWithProductsEntity> products = context.read<HomeCubit>().allProducts;

        // Filter out products with isVisible == 0
        final visibleProducts = (products.length > categoryIndex)
            ? products[categoryIndex].products.where((product) => product.isVisible == 1).toList()
            : [];

        // If no products are available or all products are invisible, hide this section
        if (visibleProducts.isEmpty) return SizedBox.shrink();

        // Show the category title and the product grid if visible products exist
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CategoryTitle(title: categoryTitle),
            SizedBox(height: 10.h),
            ProductGrid(products: visibleProducts.cast<ProductEntity>()),
          ],
        );
      },
    );
  }
}
