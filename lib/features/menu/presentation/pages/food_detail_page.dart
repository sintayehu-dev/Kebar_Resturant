import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_radius.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/restaurant_theme_extension.dart';
import '../../../../core/presentation/widgets/app_button.dart';
import '../../../../core/presentation/animations/micro_interactions.dart';
import '../../domain/entities/food_item.dart';

/// Food detail page with hero animation and customization options
class FoodDetailPage extends StatefulWidget {
  const FoodDetailPage({
    super.key,
    required this.foodItem,
    this.heroTag,
  });

  final FoodItem foodItem;
  final String? heroTag;

  @override
  State<FoodDetailPage> createState() => _FoodDetailPageState();
}

class _FoodDetailPageState extends State<FoodDetailPage>
    with TickerProviderStateMixin {
  late AnimationController _slideController;
  late AnimationController _fadeController;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;

  int _quantity = 1;
  String _selectedSize = 'Regular';
  List<String> _selectedExtras = [];
  String _specialRequests = '';
  final TextEditingController _requestsController = TextEditingController();

  final List<String> _availableSizes = ['Small', 'Regular', 'Large'];
  final List<String> _availableExtras = [
    'Extra Cheese',
    'Extra Sauce',
    'No Onions',
    'Spicy',
    'Extra Crispy',
  ];

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _startAnimations();
  }

  void _initializeAnimations() {
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ));

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    ));
  }

  void _startAnimations() {
    Future.delayed(const Duration(milliseconds: 100), () {
      _slideController.forward();
    });
    Future.delayed(const Duration(milliseconds: 200), () {
      _fadeController.forward();
    });
  }

  @override
  void dispose() {
    _slideController.dispose();
    _fadeController.dispose();
    _requestsController.dispose();
    super.dispose();
  }

  void _incrementQuantity() {
    setState(() {
      _quantity++;
    });
  }

  void _decrementQuantity() {
    if (_quantity > 1) {
      setState(() {
        _quantity--;
      });
    }
  }

  void _toggleExtra(String extra) {
    setState(() {
      if (_selectedExtras.contains(extra)) {
        _selectedExtras.remove(extra);
      } else {
        _selectedExtras.add(extra);
      }
    });
  }

  double _calculateTotalPrice() {
    double basePrice = widget.foodItem.price;

    // Size multiplier
    switch (_selectedSize) {
      case 'Small':
        basePrice *= 0.8;
        break;
      case 'Large':
        basePrice *= 1.3;
        break;
    }

    // Extra charges
    basePrice += _selectedExtras.length * 1.5;

    return basePrice * _quantity;
  }

  void _addToCart() {
    // TODO: Implement add to cart functionality
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${widget.foodItem.name} (x$_quantity) added to cart',
        ),
        backgroundColor: AppColors.successGreen,
        duration: const Duration(seconds: 2),
      ),
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final restaurantTheme = theme.restaurantTheme;

    return Scaffold(
      backgroundColor: AppColors.surfaceColor,
      body: CustomScrollView(
        slivers: [
          // Hero Image App Bar
          SliverAppBar(
            expandedHeight: 300.h,
            pinned: true,
            backgroundColor: AppColors.primaryOrange,
            leading: IconButton(
              onPressed: () => Navigator.of(context).pop(),
              icon: Container(
                padding: EdgeInsets.all(AppSpacing.xs),
                decoration: BoxDecoration(
                  color: AppColors.black.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Icon(
                  Icons.arrow_back,
                  color: AppColors.white,
                  size: 20.sp,
                ),
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  // Hero Image
                  Hero(
                    tag: widget.heroTag ?? 'food_${widget.foodItem.id}',
                    child: widget.foodItem.imageUrl != null
                        ? Image.network(
                            widget.foodItem.imageUrl!,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                _buildImagePlaceholder(),
                          )
                        : _buildImagePlaceholder(),
                  ),

                  // Gradient Overlay
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          AppColors.black.withValues(alpha: 0.3),
                        ],
                      ),
                    ),
                  ),

                  // Special Badge
                  if (widget.foodItem.isSpecial)
                    Positioned(
                      top: 60.h,
                      right: AppSpacing.md,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: AppSpacing.sm,
                          vertical: AppSpacing.xs,
                        ),
                        decoration: BoxDecoration(
                          color: restaurantTheme.specialOfferBadgeColor,
                          borderRadius: AppRadius.badge,
                        ),
                        child: Text(
                          'Special Offer',
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: AppColors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),

          // Content
          SliverToBoxAdapter(
            child: SlideTransition(
              position: _slideAnimation,
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Food Info Section
                    _buildFoodInfoSection(theme, restaurantTheme),

                    // Size Selection
                    _buildSizeSelection(theme),

                    // Extras Selection
                    _buildExtrasSelection(theme),

                    // Special Requests
                    _buildSpecialRequests(theme),

                    // Quantity and Add to Cart
                    _buildQuantityAndCartSection(theme),

                    SizedBox(height: AppSpacing.xxl),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImagePlaceholder() {
    return Container(
      color: AppColors.lightGray,
      child: Icon(
        Icons.restaurant_menu,
        size: 80.sp,
        color: AppColors.mediumGray,
      ),
    );
  }

  Widget _buildFoodInfoSection(
      ThemeData theme, RestaurantThemeExtension restaurantTheme) {
    return Container(
      padding: AppSpacing.paddingMd,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Name and Category
          Row(
            children: [
              Expanded(
                child: Text(
                  widget.foodItem.name,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: AppColors.deepBrown,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: AppSpacing.xs,
                ),
                decoration: BoxDecoration(
                  color:
                      _getCategoryColor(restaurantTheme).withValues(alpha: 0.1),
                  borderRadius: AppRadius.badge,
                  border: Border.all(
                    color: _getCategoryColor(restaurantTheme)
                        .withValues(alpha: 0.3),
                  ),
                ),
                child: Text(
                  widget.foodItem.category.toUpperCase(),
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: _getCategoryColor(restaurantTheme),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: AppSpacing.sm),

          // Rating and Preparation Time
          Row(
            children: [
              if (widget.foodItem.rating != null) ...[
                Icon(
                  Icons.star,
                  size: 18.sp,
                  color: restaurantTheme.ratingStarColor,
                ),
                SizedBox(width: 4.w),
                Text(
                  widget.foodItem.rating!.toStringAsFixed(1),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: AppColors.deepBrown,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(width: AppSpacing.md),
              ],
              if (widget.foodItem.preparationTime != null) ...[
                Icon(
                  Icons.access_time,
                  size: 16.sp,
                  color: AppColors.mediumGray,
                ),
                SizedBox(width: 4.w),
                Text(
                  '${widget.foodItem.preparationTime} min',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: AppColors.mediumGray,
                  ),
                ),
              ],
            ],
          ),

          SizedBox(height: AppSpacing.md),

          // Description
          if (widget.foodItem.description != null)
            Text(
              widget.foodItem.description!,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: AppColors.darkGray,
                height: 1.5,
              ),
            ),

          // Allergens
          if (widget.foodItem.allergens.isNotEmpty) ...[
            SizedBox(height: AppSpacing.md),
            Wrap(
              spacing: AppSpacing.xs,
              runSpacing: AppSpacing.xs,
              children: widget.foodItem.allergens.map((allergen) {
                return Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm,
                    vertical: AppSpacing.xs / 2,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.warningOrange.withValues(alpha: 0.1),
                    borderRadius: AppRadius.badge,
                    border: Border.all(
                      color: AppColors.warningOrange.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Text(
                    allergen.toUpperCase(),
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: AppColors.warningOrange,
                      fontWeight: FontWeight.w500,
                      fontSize: 10.sp,
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSizeSelection(ThemeData theme) {
    return Container(
      padding: AppSpacing.paddingMd,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Size',
            style: theme.textTheme.titleMedium?.copyWith(
              color: AppColors.deepBrown,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: AppSpacing.sm),
          Row(
            children: _availableSizes.map((size) {
              final isSelected = size == _selectedSize;
              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(right: AppSpacing.sm),
                  child: GestureDetector(
                    onTap: () => setState(() => _selectedSize = size),
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: AppSpacing.sm),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.primaryOrange
                            : AppColors.lightGray,
                        borderRadius: AppRadius.button,
                        border: Border.all(
                          color: isSelected
                              ? AppColors.primaryOrange
                              : AppColors.mediumGray.withValues(alpha: 0.3),
                        ),
                      ),
                      child: Text(
                        size,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: isSelected
                              ? AppColors.white
                              : AppColors.deepBrown,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildExtrasSelection(ThemeData theme) {
    return Container(
      padding: AppSpacing.paddingMd,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Extras (+\$1.50 each)',
            style: theme.textTheme.titleMedium?.copyWith(
              color: AppColors.deepBrown,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: _availableExtras.map((extra) {
              final isSelected = _selectedExtras.contains(extra);
              return GestureDetector(
                onTap: () => _toggleExtra(extra),
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.sm,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.primaryOrange.withValues(alpha: 0.1)
                        : AppColors.lightGray,
                    borderRadius: AppRadius.chip,
                    border: Border.all(
                      color: isSelected
                          ? AppColors.primaryOrange
                          : AppColors.mediumGray.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        isSelected
                            ? Icons.check_circle
                            : Icons.add_circle_outline,
                        size: 16.sp,
                        color: isSelected
                            ? AppColors.primaryOrange
                            : AppColors.mediumGray,
                      ),
                      SizedBox(width: AppSpacing.xs),
                      Text(
                        extra,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: isSelected
                              ? AppColors.primaryOrange
                              : AppColors.deepBrown,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildSpecialRequests(ThemeData theme) {
    return Container(
      padding: AppSpacing.paddingMd,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Special Requests',
            style: theme.textTheme.titleMedium?.copyWith(
              color: AppColors.deepBrown,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: AppSpacing.sm),
          TextField(
            controller: _requestsController,
            maxLines: 3,
            decoration: InputDecoration(
              hintText: 'Any special instructions for your order...',
              hintStyle: theme.textTheme.bodyMedium?.copyWith(
                color: AppColors.mediumGray,
              ),
              filled: true,
              fillColor: AppColors.lightGray,
              border: OutlineInputBorder(
                borderRadius: AppRadius.textField,
                borderSide: BorderSide.none,
              ),
              contentPadding: AppSpacing.paddingMd,
            ),
            onChanged: (value) => _specialRequests = value,
          ),
        ],
      ),
    );
  }

  Widget _buildQuantityAndCartSection(ThemeData theme) {
    return Container(
      padding: AppSpacing.paddingMd,
      child: Column(
        children: [
          // Quantity Selector
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Quantity',
                style: theme.textTheme.titleMedium?.copyWith(
                  color: AppColors.deepBrown,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Row(
                children: [
                  MicroInteractions.animatedButton(
                    onPressed: _quantity > 1 ? _decrementQuantity : null,
                    scaleDown: 0.9,
                    child: Container(
                      padding: EdgeInsets.all(AppSpacing.xs),
                      decoration: BoxDecoration(
                        color: _quantity > 1
                            ? AppColors.lightGray
                            : AppColors.lightGray.withValues(alpha: 0.5),
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Icon(
                        Icons.remove,
                        size: 20.sp,
                        color: _quantity > 1
                            ? AppColors.deepBrown
                            : AppColors.mediumGray,
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 50.w,
                    child: MicroInteractions.animatedCounter(
                      value: _quantity,
                      textStyle: theme.textTheme.titleLarge?.copyWith(
                        color: AppColors.deepBrown,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  MicroInteractions.animatedButton(
                    onPressed: _incrementQuantity,
                    scaleDown: 0.9,
                    child: Container(
                      padding: EdgeInsets.all(AppSpacing.xs),
                      decoration: BoxDecoration(
                        color: AppColors.primaryOrange,
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Icon(
                        Icons.add,
                        size: 20.sp,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),

          SizedBox(height: AppSpacing.lg),

          // Total Price and Add to Cart Button
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Total',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: AppColors.mediumGray,
                    ),
                  ),
                  Text(
                    '\$${_calculateTotalPrice().toStringAsFixed(2)}',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      color: AppColors.deepBrown,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              SizedBox(width: AppSpacing.lg),
              Expanded(
                child: AppButton(
                  label: 'Add to Cart',
                  onPressed: _addToCart,
                  backgroundColor: AppColors.primaryOrange,
                  textColor: AppColors.white,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Color _getCategoryColor(RestaurantThemeExtension restaurantTheme) {
    final categoryLower = widget.foodItem.category.toLowerCase();
    return restaurantTheme.categoryColors[categoryLower] ??
        AppColors.primaryOrange;
  }
}
