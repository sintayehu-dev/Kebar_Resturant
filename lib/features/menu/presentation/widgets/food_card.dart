import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_radius.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/restaurant_theme_extension.dart';
import '../../../../core/presentation/widgets/restaurant_card.dart';
import '../../../../core/presentation/animations/micro_interactions.dart';
import '../../../../core/utils/accessibility_utils.dart';

/// Food item card widget with restaurant styling
class FoodCard extends StatelessWidget {
  const FoodCard({
    super.key,
    required this.name,
    required this.price,
    this.description,
    this.imageUrl,
    this.category,
    this.isSpecial = false,
    this.rating,
    this.onTap,
    this.onAddToCart,
  });

  final String name;
  final double price;
  final String? description;
  final String? imageUrl;
  final String? category;
  final bool isSpecial;
  final double? rating;
  final VoidCallback? onTap;
  final VoidCallback? onAddToCart;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final restaurantTheme = theme.restaurantTheme;

    // Create semantic label for the food card
    final semanticLabel = AccessibilityUtils.createSemanticLabel(
      label: name,
      value: 'Price \$${price.toStringAsFixed(2)}',
      hint: description != null ? description! : 'Tap to view details',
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Food Image with Special Offer Badge - Compact height
              SizedBox(
                height: 100.h, // Fixed compact height
                child: _buildImageSection(context, restaurantTheme),
              ),

              // Food Information - Compact content area
              Expanded(
                child: Padding(
                  padding: EdgeInsets.all(AppSpacing.sm), // Reduced padding
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Category Badge and Rating Row - Compact
                      if (category != null || rating != null) ...[
                        _buildCategoryAndRatingRow(context, restaurantTheme),
                        SizedBox(height: AppSpacing.xs / 2), // Reduced spacing
                      ],

                      // Food Name - Single line only
                      Text(
                        name,
                        style: theme.textTheme.titleSmall?.copyWith( // Smaller text
                          fontWeight: FontWeight.w600,
                          color: AppColors.deepBrown,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),

                      // Description - Only if very short
                      if (description != null && description!.length < 30) ...[
                        SizedBox(height: AppSpacing.xs / 2), // Minimal spacing
                        Text(
                          description!,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: AppColors.mediumGray,
                            fontSize: 10.sp, // Smaller font
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],

                      // Spacer to push price to bottom
                      const Spacer(),

                      // Price and Add to Cart Row - Compact
                      _buildPriceAndActionRow(context, restaurantTheme),
                    ],
                  ),
                ),
              ),
            ],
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
              tag: 'food_${name.hashCode}',
              child: imageUrl != null
                  ? Image.network(
                      imageUrl!,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          _buildImagePlaceholder(),
                    )
                  : _buildImagePlaceholder(),
            ),

            // Special Offer Badge - Smaller
            if (isSpecial)
              Positioned(
                top: AppSpacing.xs,
                left: AppSpacing.xs,
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSpacing.xs,
                    vertical: 2.h,
                  ),
                  decoration: BoxDecoration(
                    color: restaurantTheme.specialOfferBadgeColor,
                    borderRadius: AppRadius.badge,
                  ),
                  child: Text(
                    'Special',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: AppColors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 8.sp, // Smaller font
                        ),
                  ),
                ),
              ),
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
        if (category != null)
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.xs,
              vertical: 1.h,
            ),
            decoration: BoxDecoration(
              color: _getCategoryColor(restaurantTheme).withOpacity(0.1),
              borderRadius: AppRadius.badge,
              border: Border.all(
                color: _getCategoryColor(restaurantTheme).withOpacity(0.3),
                width: 0.5,
              ),
            ),
            child: Text(
              category!.toUpperCase(),
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: _getCategoryColor(restaurantTheme),
                    fontWeight: FontWeight.w600,
                    fontSize: 8.sp, // Smaller font
                  ),
            ),
          ),

        if (category != null && rating != null) SizedBox(width: AppSpacing.xs),

        // Rating - Smaller
        if (rating != null)
          Row(
            children: [
              Icon(
                Icons.star,
                size: 10.sp, // Smaller icon
                color: restaurantTheme.ratingStarColor,
              ),
              SizedBox(width: 1.w),
              Text(
                rating!.toStringAsFixed(1),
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
          '\$${price.toStringAsFixed(2)}',
          style: Theme.of(context).textTheme.titleSmall?.copyWith( // Smaller text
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
                semanticLabel: 'Add $name to cart',
              ),
            ),
          ),
      ],
    );
  }

  Color _getCategoryColor(RestaurantThemeExtension restaurantTheme) {
    if (category == null) return AppColors.primaryOrange;

    final categoryLower = category!.toLowerCase();
    return restaurantTheme.categoryColors[categoryLower] ??
        AppColors.primaryOrange;
  }
}
