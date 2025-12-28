// lib/features/home/presentation/pages/home_screen.dart
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:FreshBite/core/utils/app_colors.dart';
import 'package:FreshBite/features/home/domain/entities/products_entity.dart';
import 'package:FreshBite/features/home/presentation/manager/home_cubit.dart';
import 'package:FreshBite/features/home/presentation/widgets/banner_widget.dart';
import 'package:FreshBite/features/home/presentation/widgets/category_title_widget.dart';
import 'package:FreshBite/features/home/presentation/widgets/location_header_widget.dart';
import 'package:FreshBite/features/home/presentation/widgets/product_grid_widget.dart';
import 'package:FreshBite/features/home/presentation/widgets/product_skeletonizer_widget.dart';
import 'package:FreshBite/features/home/presentation/widgets/skeleton_banner_widget.dart';
import 'package:FreshBite/features/home/presentation/widgets/skeleton_setting_text.dart';
import 'package:FreshBite/generated/locale_keys.g.dart';
import 'package:FreshBite/injection_container.dart';
import '../widgets/fliter_widget.dart';
import 'categories_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  // Horizontal controller for the category chips row
  final ScrollController _scrollController = ScrollController();

  // Vertical controller for the whole page to detect "near bottom" and load more
  final ScrollController _pageController = ScrollController();

  // Keys to measure/scroll to category chips
  final Map<int?, GlobalKey> _buttonKeys = {};

  late final HomeCubit _homeCubit;

  // Animation controllers
  late AnimationController _headerAnimationController;
  late AnimationController _bannerAnimationController;
  late AnimationController _categoryAnimationController;
  late AnimationController _productsAnimationController;

  // Animations
  late Animation<double> _headerFadeAnimation;
  late Animation<Offset> _headerSlideAnimation;
  late Animation<double> _bannerFadeAnimation;
  late Animation<Offset> _bannerSlideAnimation;
  late Animation<double> _categoryFadeAnimation;
  late Animation<Offset> _categorySlideAnimation;
  late Animation<double> _productsFadeAnimation;

  bool _hasAnimated = false;
  bool _isInitialLoad = true;

  @override
  void initState() {
    super.initState();
    _homeCubit = getIt<HomeCubit>();
    _initializeKeys();
    _homeCubit.init(context);
    _pageController.addListener(_onVerticalScroll);
    
    // Initialize animation controllers with fast, smooth timing
    _headerAnimationController = AnimationController(
      duration: const Duration(milliseconds: 450),
      vsync: this,
    );
    
    _bannerAnimationController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    
    _categoryAnimationController = AnimationController(
      duration: const Duration(milliseconds: 550),
      vsync: this,
    );
    
    _productsAnimationController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    // Setup animations with smooth, fast curves
    _headerFadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _headerAnimationController,
        curve: Curves.easeOutQuart,
      ),
    );
    _headerSlideAnimation = Tween<Offset>(
      begin: const Offset(0, -0.2),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _headerAnimationController,
        curve: Curves.easeOutQuart,
      ),
    );

    _bannerFadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _bannerAnimationController,
        curve: Curves.easeOutQuart,
      ),
    );
    _bannerSlideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.15),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _bannerAnimationController,
        curve: Curves.easeOutQuart,
      ),
    );

    _categoryFadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _categoryAnimationController,
        curve: Curves.easeOutQuart,
      ),
    );
    _categorySlideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.15),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _categoryAnimationController,
        curve: Curves.easeOutQuart,
      ),
    );

    _productsFadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _productsAnimationController,
        curve: Curves.easeOutQuart,
      ),
    );
  }

  void _startAnimations() {
    if (_hasAnimated || !mounted) return;
    
    _hasAnimated = true;
    
    // Start all animations immediately with no delays for professional feel
    _headerAnimationController.forward();
    _bannerAnimationController.forward();
    _categoryAnimationController.forward();
    _productsAnimationController.forward();
  }

  void _resetAnimations() {
    _hasAnimated = false;
    _headerAnimationController.reset();
    _bannerAnimationController.reset();
    _categoryAnimationController.reset();
    _productsAnimationController.reset();
  }

  // FIX: define the missing method to initialize/refresh category chip keys
  void _initializeKeys() {
    _buttonKeys.clear();
    // Optionally keep a null key if needed elsewhere; safe to omit if unused
    _buttonKeys[null] = GlobalKey();
    for (final c in _homeCubit.categories) {
      _buttonKeys[c.id] = GlobalKey();
    }
  }

  void _onVerticalScroll() {
    if (!_pageController.hasClients) return;
    final position = _pageController.position;
    const threshold = 320.0; // px before reaching bottom
    if (position.pixels >= position.maxScrollExtent - threshold) {
      _homeCubit.loadMoreProducts();
    }
  }

  void _scrollToSelectedCategory(int? selectedId) {
    if (!_scrollController.hasClients || selectedId == null) return;
    final idx = _homeCubit.categories.indexWhere((c) => c.id == selectedId);
    if (idx == -1) return;
    final double offset = idx * 150.0; // rough item width spacing
    _scrollController.animateTo(
      offset,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _pageController.removeListener(_onVerticalScroll);
    _pageController.dispose();
    _scrollController.dispose();
    _headerAnimationController.dispose();
    _bannerAnimationController.dispose();
    _categoryAnimationController.dispose();
    _productsAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeCubit, HomeState>(
      listenWhen: (p, c) => c is HomeLoaded || c is HomeProductUpdated,
      listener: (context, state) {
        if (state is HomeLoaded) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) {
              _scrollToSelectedCategory(state.selectedCategoryId);
              // Only start animations on initial load
              if (_isInitialLoad && !_hasAnimated) {
                _isInitialLoad = false;
                _startAnimations();
              }
            }
          });
        }
        if (state is HomeProductUpdated) {
          // Categories may have changed; refresh keys so taps/scroll remain accurate
          _initializeKeys();
          // Don't restart animations on product updates - content updates smoothly
        }
      },
      buildWhen: (p, c) =>
      c is HomeInitial ||
          c is HomeLoading ||
          c is HomeProductsLoading ||
          c is HomeLoaded ||
          c is HomeError ||
          c is HomeProductUpdated,
      builder: (context, state) {
        final isBootLoading = state is HomeLoading || state is HomeInitial;
        final isProductsLoading = state is HomeProductsLoading;

        return Scaffold(
          body: SafeArea(
            child: SingleChildScrollView(
              controller: _pageController, // attach for lazy load
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  SizedBox(height: 20.h),
                  // Animated header
                  SlideTransition(
                    position: _headerSlideAnimation,
                    child: FadeTransition(
                      opacity: _headerFadeAnimation,
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: LocationHeader(),
                      ),
                    ),
                  ),
                  SizedBox(height: 20.h),
                  // Banner - show skeleton directly when loading, animated when loaded
                  Builder(
                    builder: (context) {
                      final cubit = context.read<HomeCubit>();
                      final settings = cubit.settingsEntity;
                      final isLoading = isBootLoading || settings == null;
                      
                      if (isLoading) {
                        // Show skeleton directly without animations
                        return const SkeletonBannerWidget();
                      }
                      
                      // Show animated banner when loaded
                      return SlideTransition(
                        position: _bannerSlideAnimation,
                        child: FadeTransition(
                          opacity: _bannerFadeAnimation,
                          child: const BannerWidget(),
                        ),
                      );
                    },
                  ),
                  SizedBox(height: 15.h),

                  // Initial boot skeletons (settings + initial products)
                  if (isBootLoading)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: const SkeletonSettingText(),
                        ),
                        SizedBox(height: 15.h),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: const ProductSkeleton(),
                        ),
                      ],
                    )
                  else if (state is HomeError)
                    Padding(
                      padding: EdgeInsets.all(16.w),
                      child: Text(
                        state.message,
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(color: AppColors.secondColor),
                      ),
                    )
                  else
                  // Main content when not boot-loading
                    SlideTransition(
                      position: _categorySlideAnimation,
                      child: FadeTransition(
                        opacity: _categoryFadeAnimation,
                        child: Column(
                          children: [
                            SizedBox(height: 10.h),
                            _buildCategorySection(
                              context,
                              title: LocaleKeys.categoryTitle.tr(),
                              showFilterBar: true,
                              showSpecialTuesday: false,
                              isProductsLoading: isProductsLoading,
                            ),
                            // Load-more footer
                            Padding(
                              padding: EdgeInsets.symmetric(vertical: 12.h),
                              child: _LoadMoreFooter(
                                isLoadingMore: _homeCubit.isLoadingMore,
                                hasMore: _homeCubit.hasMore,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                  SizedBox(height: 15.h),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildCategorySection(
      BuildContext context, {
        required String title,
        required bool showFilterBar,
        required bool showSpecialTuesday,
        required bool isProductsLoading,
      }) {
    final homeCubit = context.read<HomeCubit>();
    final List<CategoryWithProductsEntity> groups = homeCubit.allProducts;

    // Flatten to feed a single grid section
    final List<ProductEntity> flat = groups.expand((g) => g.products).toList();

    // Visibility + optional Tuesday filter
    final List<ProductEntity> visibleProducts = flat
        .where((p) => p.isVisible == 1 && (!showSpecialTuesday || p.visibleTuesday == 1))
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title + View All
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: CategoryTitle(title: title),
            ),
            TextButton(
              style: TextButton.styleFrom(
                foregroundColor: AppColors.secondColor,
                padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) =>   CategoryScreen()),
                );
              },
              child: Text(
                LocaleKeys.view_all.tr(),
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w300,
                  color: AppColors.secondColor,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 2.h),

        // Filter bar (categories chips) only for the main section
        if (showFilterBar)
          Padding(
            padding: const EdgeInsets.only(right: 4.0),
            child: CategoryFilter(
              scrollController: _scrollController,
              buttonKeys: _buttonKeys,
            ),
          ),

        SizedBox(height: 15.h),

        // Products area: skeleton while refetching; empty if none; else grid
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Builder(
            builder: (_) {
              if (isProductsLoading) {
                return const ProductSkeleton();
              }
              if (visibleProducts.isEmpty) {
                return _EmptyProducts(message: LocaleKeys.noProducts.tr());
              }
              return FadeTransition(
                opacity: _productsFadeAnimation,
                child: ProductGrid(products: visibleProducts),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _LoadMoreFooter extends StatelessWidget {
  final bool isLoadingMore;
  final bool hasMore;
  const _LoadMoreFooter({required this.isLoadingMore, required this.hasMore});

  @override
  Widget build(BuildContext context) {
    if (isLoadingMore) {
      return const Center(
        child: SizedBox(
            width: 24, height: 24, child: CircularProgressIndicator(strokeWidth: 2)),
      );
    }
    if (!hasMore) {
      return const SizedBox.shrink(); // or show a subtle "No more items"
    }
    return const SizedBox.shrink(); // idle
  }
}

class _EmptyProducts extends StatelessWidget {
  final String message;
  const _EmptyProducts({required this.message});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180,
      child: Center(
        child: Text(
          message,
          style: Theme.of(context).textTheme.bodyMedium,
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
