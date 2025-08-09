import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_radius.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/cart_item.dart';

/// Widget that displays a cart item with quantity controls and customizations
class CartItemTile extends StatelessWidget {
  const CartItemTile({
    super.key,
    required this.cartItem,
    required this.onQuantityChanged,
    required this.onRemove,
  });

  final CartItem cartItem;
  final Function(int quantity) onQuantityChanged;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: AppSpacing.sm),
      padding: EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: AppRadius.card,
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Food Image
          _buildFoodImage(),
          SizedBox(width: AppSpacing.md),

          // Food Details
          Expanded(
            child: _buildFoodDetails(context),
          ),

          // Quantity Controls
          _buildQuantityControls(),
        ],
      ),
    );
  }

  Widget _buildFoodImage() {
    return Container(
      width: 80.w,
      height: 80.w,
      decoration: BoxDecoration(
        borderRadius: AppRadius.borderMd,
        color: AppColors.lightGray,
      ),
      child: cartItem.foodItem.imageUrl != null
          ? ClipRRect(
              borderRadius: AppRadius.borderMd,
              child: Image.network(
                cartItem.foodItem.imageUrl!,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    _buildImagePlaceholder(),
              ),
            )
          : _buildImagePlaceholder(),
    );
  }

  Widget _buildImagePlaceholder() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: AppRadius.borderMd,
        color: AppColors.lightGray,
      ),
      child: Icon(
        HugeIcons.strokeRoundedRestaurant01,
        size: 32.sp,
        color: AppColors.mediumGray,
      ),
    );
  }

  Widget _buildFoodDetails(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Food Name
        Text(
          cartItem.foodItem.name,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: AppColors.darkGray,
              ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),

        SizedBox(height: AppSpacing.xs),

        // Price per item
        Text(
          '\$${cartItem.foodItem.price.toStringAsFixed(2)}',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.primaryOrange,
                fontWeight: FontWeight.w600,
              ),
        ),

        // Customizations
        if (cartItem.customizations.isNotEmpty) ...[
          SizedBox(height: AppSpacing.xs),
          _buildCustomizations(context),
        ],

        // Special Instructions
        if (cartItem.specialInstructions != null &&
            cartItem.specialInstructions!.isNotEmpty) ...[
          SizedBox(height: AppSpacing.xs),
          _buildSpecialInstructions(context),
        ],

        SizedBox(height: AppSpacing.sm),

        // Total Price
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Total: \$${cartItem.totalPrice.toStringAsFixed(2)}',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: AppColors.darkGray,
                    fontWeight: FontWeight.w700,
                  ),
            ),
            // Remove Button
            GestureDetector(
              onTap: onRemove,
              child: Container(
                padding: EdgeInsets.all(AppSpacing.xs),
                decoration: BoxDecoration(
                  color: AppColors.errorRed.withOpacity(0.1),
                  borderRadius: AppRadius.borderSm,
                ),
                child: Icon(
                  HugeIcons.strokeRoundedDelete02,
                  size: 16.sp,
                  color: AppColors.errorRed,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCustomizations(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.xs,
      runSpacing: AppSpacing.xs / 2,
      children: cartItem.customizations.map((customization) {
        return Container(
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.sm,
            vertical: AppSpacing.xs / 2,
          ),
          decoration: BoxDecoration(
            color: AppColors.warmYellow.withOpacity(0.2),
            borderRadius: AppRadius.badge,
          ),
          child: Text(
            customization,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.deepBrown,
                  fontSize: 10.sp,
                ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildSpecialInstructions(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: AppColors.lightGray,
        borderRadius: AppRadius.borderSm,
      ),
      child: Row(
        children: [
          Icon(
            HugeIcons.strokeRoundedNote,
            size: 14.sp,
            color: AppColors.mediumGray,
          ),
          SizedBox(width: AppSpacing.xs),
          Expanded(
            child: Text(
              cartItem.specialInstructions!,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.darkGray,
                    fontStyle: FontStyle.italic,
                  ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuantityControls() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceColor,
        borderRadius: AppRadius.borderMd,
        border: Border.all(
          color: AppColors.lightGray,
          width: 1,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Increase Button
          GestureDetector(
            onTap: () => onQuantityChanged(cartItem.quantity + 1),
            child: Container(
              padding: EdgeInsets.all(AppSpacing.sm),
              decoration: BoxDecoration(
                color: AppColors.primaryOrange.withOpacity(0.1),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(AppRadius.md),
                  topRight: Radius.circular(AppRadius.md),
                ),
              ),
              child: Icon(
                HugeIcons.strokeRoundedAdd01,
                size: 16.sp,
                color: AppColors.primaryOrange,
              ),
            ),
          ),

          // Quantity Display
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.sm,
            ),
            child: Text(
              cartItem.quantity.toString(),
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.darkGray,
              ),
            ),
          ),

          // Decrease Button
          GestureDetector(
            onTap: cartItem.quantity > 1
                ? () => onQuantityChanged(cartItem.quantity - 1)
                : null,
            child: Container(
              padding: EdgeInsets.all(AppSpacing.sm),
              decoration: BoxDecoration(
                color: cartItem.quantity > 1
                    ? AppColors.primaryOrange.withOpacity(0.1)
                    : AppColors.lightGray,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(AppRadius.md),
                  bottomRight: Radius.circular(AppRadius.md),
                ),
              ),
              child: Icon(
                HugeIcons.strokeRoundedRemove01,
                size: 16.sp,
                color: cartItem.quantity > 1
                    ? AppColors.primaryOrange
                    : AppColors.mediumGray,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
