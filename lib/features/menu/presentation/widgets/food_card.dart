import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_radius.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/restaurant_theme_extension.dart';
import '../../../../core/presentation/widgets/restaurant_card.dart';
import '../../../../core/presentation/animations/micro_interactions.dart';
import '../../../../core/utils/accessibility_utils.dart';
import '../../domain/entities/food.dart';

/// Food item card widget with restaurant styling
class FoodCard extends StatelessWidget {
  const FoodCard({
    super.key,
    required this.food,
    this.onTap,
    this.onAddToCart,
  });

  final Food food;
  final VoidCallback? onTap;
  final VoidCallback? onAddToCart;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final restaurantTheme = theme.restaurantTheme;

    // Create semantic label for the food card
    final semanticLabel = AccessibilityUtils.createSemanticLabel(
      label: food.name ?? 'Unknown Item',
      value: 'Price \$${food.price.toStringAsFixed(2)}',
      hint: 'Tap to view details',
    );

    return Semantics(
      label: semanticLabel,
      button: onTap != null,
      enabled: onTap != null,
      onTap: onTap,
      child: AccessibilityUtils.ensureTouchTargetSize(
        child: RestaurantCard(
          onTap: onTap,
          padding: EdgeInsets.zero,
          child: LayoutBuilder(
            builder: (context, constraints) {
              // Debug: Print available space
              print(
                  'FoodCard Debug - Available: ${constraints.maxWidth}x${constraints.maxHeight}');

              // Calculate exact heights to prevent overflow
              final imageHeight = constraints.maxHeight * 0.55; // 55% for image
              final contentHeight =
                  constraints.maxHeight * 0.45; // 45% for content

              print(
                  '📏 Image: ${imageHeight.toStringAsFixed(1)}h, Content: ${contentHeight.toStringAsFixed(1)}h');

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Food Image - Fixed height
                  Container(
                    height: imageHeight,
                    width: double.infinity,
                    child: _buildImageSection(context, restaurantTheme),
                  ),

                  // Food Information - Fixed height to prevent overflow
                  Container(
                    height: contentHeight,
                    padding: EdgeInsets.all(4.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Top section: Category and Name - Fixed height
                        Container(
                          height: contentHeight * 0.7, // 70% of content for top
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              // Category Badge and Rating Row - Fixed height
                              Container(
                                height: 14.h,
                                child: _buildCategoryAndRatingRow(
                                    context, restaurantTheme),
                              ),

                              SizedBox(height: 2.h),

                              // Food Name - Fixed height
                              Container(
                                height: 12.h,
                                child: Text(
                                  food.name ?? 'Unknown Item',
                                  style: theme.textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.deepBrown,
                                    fontSize: 9.sp, // Very small font
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Bottom section: Price and Add to Cart - Fixed height
                        Container(
                          height:
                              contentHeight * 0.3, // 30% of content for bottom
                          child:
                              _buildPriceAndActionRow(context, restaurantTheme),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildImageSection(
      BuildContext context, RestaurantThemeExtension restaurantTheme) {
    final border = BorderRadius.only(
      topLeft: Radius.circular(AppRadius.lg),
      topRight: Radius.circular(AppRadius.lg),
    );
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: border,
        color: AppColors.lightGray,
      ),
      child: ClipRRect(
        borderRadius: border,
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Image or Placeholder with Hero
            Hero(
              tag: 'food_${food.id}',
              child: food.foodImage != null
                  ? Image.network(
                      food.foodImage!,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          _buildImagePlaceholder(),
                    )
                  : _buildImagePlaceholder(),
            ),

            // Special Offer Badge - Smaller (if needed)
            // You can add logic here to determine if food is special
          ],
        ),
      ),
    );
  }

  Widget _buildImagePlaceholder() {
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: AppColors.lightGray,
      child: Icon(
        Icons.restaurant_menu,
        size: 32.sp, // Smaller icon
        color: AppColors.mediumGray,
      ),
    );
  }

  Widget _buildCategoryAndRatingRow(
      BuildContext context, RestaurantThemeExtension restaurantTheme) {
    return Row(
      children: [
        // Category Badge - Smaller
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.xs,
            vertical: 1.h,
          ),
          decoration: BoxDecoration(
            color: _getCategoryColor(restaurantTheme).withValues(alpha: 0.1),
            borderRadius: AppRadius.badge,
            border: Border.all(
              color: _getCategoryColor(restaurantTheme).withValues(alpha: 0.3),
              width: 0.5,
            ),
          ),
          child: Text(
            'FOOD', // Default category since Food entity doesn't have category
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: _getCategoryColor(restaurantTheme),
                  fontWeight: FontWeight.w600,
                  fontSize: 8.sp, // Smaller font
                ),
          ),
        ),

        SizedBox(width: AppSpacing.xs),

        // Rating - Smaller (default rating since Food entity doesn't have rating)
        Row(
          children: [
            Icon(
              Icons.star,
              size: 10.sp, // Smaller icon
              color: restaurantTheme.ratingStarColor,
            ),
            SizedBox(width: 1.w),
            Text(
              '4.5', // Default rating
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: AppColors.deepBrown,
                    fontWeight: FontWeight.w500,
                    fontSize: 10.sp, // Smaller font
                  ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildPriceAndActionRow(
      BuildContext context, RestaurantThemeExtension restaurantTheme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Price - Smaller
        Text(
          '\$${food.price.toStringAsFixed(2)}',
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                // Smaller text
                color: restaurantTheme.priceTextColor,
                fontWeight: FontWeight.w700,
              ),
        ),

        // Add to Cart Button - Smaller
        if (onAddToCart != null)
          MicroInteractions.animatedButton(
            onPressed: onAddToCart,
            scaleDown: 0.9,
            child: Container(
              padding: EdgeInsets.all(AppSpacing.xs / 2), // Smaller padding
              decoration: BoxDecoration(
                color: AppColors.primaryOrange,
                borderRadius: BorderRadius.circular(16.r), // Smaller radius
              ),
              child: Icon(
                Icons.add,
                color: AppColors.white,
                size: 16.sp, // Smaller icon
                semanticLabel: 'Add ${food.name ?? 'item'} to cart',
              ),
            ),
          ),
      ],
    );
  }

  Color _getCategoryColor(RestaurantThemeExtension restaurantTheme) {
    return AppColors.primaryOrange; // Default color
  }
}
