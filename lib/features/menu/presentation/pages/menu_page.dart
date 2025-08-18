import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_breakpoints.dart';
import '../../../../core/presentation/widgets/responsive_layout.dart';
import '../../../../core/presentation/widgets/shimmer_widgets.dart' hide Column;
import '../../../../core/theme/app_colors.dart';
import '../../../../core/di/dependancy_manager.dart';
import 'dart:developer' as developer;
import '../../domain/entities/food.dart';
import '../../application/bloc/food_bloc.dart';
import '../widgets/widgets.dart';
import 'food_detail_page.dart';

/// Menu page with grid layout and filtering functionality
class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<FoodBloc>(),
      child: const MenuView(),
    );
  }
}

class MenuView extends StatefulWidget {
  const MenuView({super.key});

  @override
  State<MenuView> createState() => _MenuViewState();
}

class _MenuViewState extends State<MenuView> {
  String _selectedCategory = 'All';
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    // Fetch all food items when page loads
    context.read<FoodBloc>().add(const FoodEvent.fetchFood());
  }

  void _onCategorySelected(String category) {
    setState(() {
      _selectedCategory = category;
    });

    if (category == 'All') {
      context.read<FoodBloc>().add(const FoodEvent.fetchFood());
    } else {
      // Assuming category has an ID, you might need to map category names to IDs
      context.read<FoodBloc>().add(FoodEvent.getFoodByCategory(category));
    }
  }

  void _onSearchChanged(String query) {
    setState(() {
      _searchQuery = query;
    });

    if (query.isEmpty) {
      context.read<FoodBloc>().add(const FoodEvent.fetchFood());
    } else {
      context.read<FoodBloc>().add(FoodEvent.searchFood(query));
    }
  }

  void _onFoodItemTapped(Food item) {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => FoodDetailPage(
          food: item,
          heroTag: 'food_${item.id}',
        ),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const begin = Offset(0.0, 1.0);
          const end = Offset.zero;
          const curve = Curves.easeInOut;

          var tween = Tween(begin: begin, end: end).chain(
            CurveTween(curve: curve),
          );

          return SlideTransition(
            position: animation.drive(tween),
            child: child,
          );
        },
        transitionDuration: const Duration(milliseconds: 300),
      ),
    );
  }

  void _onAddToCart(Food item) {
    // TODO: Add to cart functionality
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${item.name} added to cart'),
        backgroundColor: AppColors.successGreen,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<FoodBloc, FoodState>(
      listenWhen: (previous, current) =>
          previous.hasError != current.hasError && current.hasError,
      listener: (context, state) {
        if (state.hasError && state.errorMessage.isNotEmpty) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.errorMessage),
              backgroundColor: AppColors.errorRed,
              duration: const Duration(seconds: 3),
              action: SnackBarAction(
                label: 'Retry',
                textColor: AppColors.white,
                onPressed: () {
                  context.read<FoodBloc>().add(const FoodEvent.fetchFood());
                },
              ),
            ),
          );
        }
      },
      builder: (context, state) {
        return Scaffold(
          body: RefreshIndicator(
            onRefresh: () async {
              context.read<FoodBloc>().add(const FoodEvent.refreshFood());
            },
            color: AppColors.primaryOrange,
            child: CustomScrollView(
              slivers: [
                // App Bar
                SliverAppBar(
                  expandedHeight: 120.h,
                  pinned: true,
                  backgroundColor: AppColors.primaryOrange,
                  flexibleSpace: FlexibleSpaceBar(
                    title: Text(
                      'Menu',
                      style: TextStyle(
                        color: AppColors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 24.sp,
                      ),
                    ),
                    centerTitle: true,
                  ),
                ),

                // Search Bar
                SliverToBoxAdapter(
                  child: ResponsiveContainer(
                    child: Column(
                      children: [
                        SizedBox(height: AppSpacing.md),
                        MenuSearchBar(
                          onSearchChanged: _onSearchChanged,
                        ),
                        SizedBox(height: AppSpacing.md),
                      ],
                    ),
                  ),
                ),

                // Category Filter
                SliverToBoxAdapter(
                  child: ResponsiveContainer(
                    child: CategoryChips(
                      selectedCategory: _selectedCategory,
                      onCategorySelected: _onCategorySelected,
                    ),
                  ),
                ),

                // Food Items Grid
                SliverToBoxAdapter(
                  child: Builder(
                    builder: (context) {
                      // Debug information
                      developer.log(
                          'FoodBloc State: isLoading=${state.isLoading}, hasError=${state.hasError}, foodsCount=${state.foods.length}',
                          name: 'MenuPage');
                      return _buildFoodContent(state);
                    },
                  ),
                ),

                // Bottom Spacing
                SliverToBoxAdapter(
                  child: SizedBox(height: AppSpacing.xxl),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildFoodContent(FoodState state) {
    if (state.isLoading) {
      return _buildShimmerGridView();
    }

    if (state.hasError) {
      return _buildErrorState(state.errorMessage);
    }

    if (state.foods.isEmpty) {
      return _buildEmptyState();
    }

    return _buildGridView(state.foods);
  }

  Widget _buildGridView(List<Food> foods) {
    return ResponsiveContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Results Header
          Padding(
            padding: AppSpacing.horizontalMd,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _getResultsText(),
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.deepBrown,
                  ),
                ),
                Text(
                  '${foods.length} items',
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: AppColors.mediumGray,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: AppSpacing.md),

          // Food Grid
          ResponsiveGrid(
            mobileColumns: 2,
            tabletColumns: 3,
            desktopColumns: 4,
            largeDesktopColumns: 5,
            spacing: AppSpacing.md,
            runSpacing: AppSpacing.md,
            padding: AppSpacing.horizontalMd,
            childAspectRatio: AppBreakpoints.responsive<double>(
              context,
              mobile: 0.75, // Increased from 0.65 to give more height
              tablet: 0.85,
              desktop: 0.95,
              largeDesktop: 1.0,
            ),
            children: foods.map((food) {
              return FoodCard(
                food: food,
                onTap: () => _onFoodItemTapped(food),
                onAddToCart: () => _onAddToCart(food),
              );
            }).toList(),
          ),

          // Load More Button (if there are more items to load)
          BlocBuilder<FoodBloc, FoodState>(
            builder: (context, state) {
              if (state.isLoadingMore) {
                return Padding(
                  padding: AppSpacing.paddingMd,
                  child: Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primaryOrange,
                    ),
                  ),
                );
              }

              // Show load more button if we have foods and not in error state
              if (foods.isNotEmpty && !state.hasError) {
                return Padding(
                  padding: AppSpacing.paddingMd,
                  child: Center(
                    child: ElevatedButton(
                      onPressed: () {
                        context
                            .read<FoodBloc>()
                            .add(const FoodEvent.loadMoreFood());
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryOrange,
                        foregroundColor: AppColors.white,
                        padding: EdgeInsets.symmetric(
                          horizontal: 24.w,
                          vertical: 12.h,
                        ),
                      ),
                      child: const Text('Load More'),
                    ),
                  ),
                );
              }

              return const SizedBox.shrink();
            },
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: AppSpacing.paddingXxl,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search_off,
            size: 80.sp,
            color: AppColors.mediumGray,
          ),
          SizedBox(height: AppSpacing.lg),
          Text(
            _searchQuery.isNotEmpty
                ? 'No items found for "$_searchQuery"'
                : 'No items available',
            style: TextStyle(
              fontSize: 18.sp,
              color: AppColors.mediumGray,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: AppSpacing.sm),
          Text(
            'Try adjusting your search or filter criteria',
            style: TextStyle(
              fontSize: 14.sp,
              color: AppColors.mediumGray,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(String message) {
    return Container(
      padding: AppSpacing.paddingXxl,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: 80.sp,
            color: AppColors.errorRed,
          ),
          SizedBox(height: AppSpacing.lg),
          Text(
            'Error loading menu',
            style: TextStyle(
              fontSize: 18.sp,
              color: AppColors.deepBrown,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: AppSpacing.sm),
          Text(
            message,
            style: TextStyle(
              fontSize: 14.sp,
              color: AppColors.mediumGray,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: AppSpacing.md),
          ElevatedButton(
            onPressed: () {
              context.read<FoodBloc>().add(const FoodEvent.fetchFood());
            },
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  Widget _buildShimmerGridView() {
    final childAspectRatio = AppBreakpoints.responsive<double>(
      context,
      mobile: 0.65,
      tablet: 0.85,
      desktop: 0.95,
      largeDesktop: 1.0,
    );

    return ResponsiveContainer(
      child: Column(
        mainAxisSize: MainAxisSize.min, // Prevent overflow
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Shimmer header
          Padding(
            padding: AppSpacing.horizontalMd,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // "Loading Menu..." shimmer text
                Container(
                  width: 140.w,
                  height: 20.h,
                  decoration: BoxDecoration(
                    color: AppColors.lightGray,
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                ),
                // "... items" shimmer text
                Container(
                  width: 60.w,
                  height: 16.h,
                  decoration: BoxDecoration(
                    color: AppColors.lightGray,
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: AppSpacing.md),

          // Shimmer grid - using ResponsiveGrid for consistent layout
          Padding(
            padding: AppSpacing.horizontalMd,
            child: ResponsiveGrid(
              mobileColumns: 2,
              tabletColumns: 3,
              desktopColumns: 4,
              largeDesktopColumns: 5,
              spacing: AppSpacing.md,
              runSpacing: AppSpacing.md,
              childAspectRatio: childAspectRatio,
              children: List.generate(6, (index) {
                // Reduced from 8 to 6 to prevent overflow
                return ShimmerWidgets.foodCardShimmer();
              }),
            ),
          ),

          SizedBox(height: AppSpacing.md), // Reduced spacing

          // Loading indicator at bottom
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircularProgressIndicator(
                  color: AppColors.primaryOrange,
                  strokeWidth: 2.0,
                ),
                SizedBox(height: AppSpacing.xs), // Reduced spacing
                Text(
                  'Loading delicious menu...',
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: AppColors.mediumGray,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: AppSpacing.md), // Bottom padding
        ],
      ),
    );
  }

  String _getResultsText() {
    if (_selectedCategory == 'All') {
      return 'All Items';
    }
    return _selectedCategory;
  }
}
