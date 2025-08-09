import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_breakpoints.dart';
import '../../../../core/presentation/widgets/responsive_layout.dart';
import '../../../../core/presentation/widgets/shimmer_widgets.dart' hide Column;
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/food_item.dart';
import '../../infrastructure/datasources/mock_menu_data_source.dart';
import '../widgets/widgets.dart';
import 'food_detail_page.dart';

/// Menu page with grid layout and filtering functionality
class MenuPage extends StatefulWidget {
  const MenuPage({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  String _selectedCategory = 'All';
  String _searchQuery = '';
  List<FoodItem> _filteredItems = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadFoodItems();
  }

  void _loadFoodItems() async {
    setState(() {
      _isLoading = true;
    });

    // Simulate network delay for demonstration
    await Future.delayed(const Duration(milliseconds: 800));

    setState(() {
      _filteredItems = MockMenuDataSource.filterFoodItems(
        category: _selectedCategory,
        searchQuery: _searchQuery,
      );
      _isLoading = false;
    });
  }

  void _onCategorySelected(String category) {
    setState(() {
      _selectedCategory = category;
    });
    _loadFoodItems();
  }

  void _onSearchChanged(String query) {
    setState(() {
      _searchQuery = query;
    });
    _loadFoodItems();
  }

  void _onFoodItemTapped(FoodItem item) {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => FoodDetailPage(
          foodItem: item,
          heroTag: 'food_${item.name.hashCode}',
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

  void _onAddToCart(FoodItem item) {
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
    return Scaffold(
      body: CustomScrollView(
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
                categories: MockMenuDataSource.categories,
                selectedCategory: _selectedCategory,
                onCategorySelected: _onCategorySelected,
              ),
            ),
          ),

          // Results Header
          SliverToBoxAdapter(
            child: ResponsiveContainer(
              child: Padding(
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
                      '${_filteredItems.length} items',
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: AppColors.mediumGray,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Food Items Grid
          _isLoading
              ? _buildShimmerGridView()
              : _filteredItems.isEmpty
                  ? SliverToBoxAdapter(
                      child: _buildEmptyState(),
                    )
                  : _buildGridView(),

          // Bottom Spacing
          SliverToBoxAdapter(
            child: SizedBox(height: AppSpacing.xxl),
          ),
        ],
      ),
    );
  }

  Widget _buildGridView() {
    return SliverToBoxAdapter(
      child: ResponsiveContainer(
        child: ResponsiveGrid(
          mobileColumns: 2,
          tabletColumns: 3,
          desktopColumns: 4,
          largeDesktopColumns: 5,
          spacing: AppSpacing.md,
          runSpacing: AppSpacing.md,
          padding: AppSpacing.horizontalMd,
          childAspectRatio: AppBreakpoints.responsive<double>(
            context,
            mobile: 0.65,
            tablet: 0.85,
            desktop: 0.95,
            largeDesktop: 1.0,
          ),
          children: _filteredItems.map((item) {
            return FoodCard(
              name: item.name,
              price: item.price,
              description: item.description,
              imageUrl: item.imageUrl,
              category: item.category,
              isSpecial: item.isSpecial,
              rating: item.rating,
              onTap: () => _onFoodItemTapped(item),
              onAddToCart: () => _onAddToCart(item),
            );
          }).toList(),
        ),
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
              color: AppColors.lightGray,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildShimmerGridView() {
    return SliverToBoxAdapter(
      child: ResponsiveContainer(
        child: ShimmerWidgets.gridShimmer(
          itemShimmer: ShimmerWidgets.foodCardShimmer(),
          itemCount: 8,
          crossAxisCount: AppBreakpoints.responsive<int>(
            context,
            mobile: 2,
            tablet: 3,
            desktop: 4,
            largeDesktop: 5,
          ),
          childAspectRatio: AppBreakpoints.responsive<double>(
            context,
            mobile: 0.65,
            tablet: 0.85,
            desktop: 0.95,
            largeDesktop: 1.0,
          ),
          padding: AppSpacing.horizontalMd,
        ),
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
