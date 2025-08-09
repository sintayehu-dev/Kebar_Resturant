import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_radius.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/presentation/widgets/app_button.dart';
import '../../../../core/presentation/widgets/app_text_field.dart';

/// Widget that displays cart summary with cost breakdown and checkout functionality
class CartSummary extends StatefulWidget {
  const CartSummary({
    super.key,
    required this.subtotal,
    required this.tax,
    required this.deliveryFee,
    this.discount = 0.0,
    this.promoCode,
    required this.onPromoCodeApplied,
    required this.onCheckout,
    this.isLoading = false,
  });

  final double subtotal;
  final double tax;
  final double deliveryFee;
  final double discount;
  final String? promoCode;
  final Function(String promoCode) onPromoCodeApplied;
  final VoidCallback onCheckout;
  final bool isLoading;

  @override
  State<CartSummary> createState() => _CartSummaryState();
}

class _CartSummaryState extends State<CartSummary> {
  final TextEditingController _promoController = TextEditingController();
  bool _showPromoField = false;
  bool _isApplyingPromo = false;

  double get total =>
      widget.subtotal + widget.tax + widget.deliveryFee - widget.discount;

  @override
  void initState() {
    super.initState();
    if (widget.promoCode != null) {
      _promoController.text = widget.promoCode!;
      _showPromoField = true;
    }
  }

  @override
  void dispose() {
    _promoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: AppRadius.topOnly,
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withOpacity(0.1),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Drag Handle
            _buildDragHandle(),

            SizedBox(height: AppSpacing.md),

            // Cost Breakdown
            _buildCostBreakdown(context),

            SizedBox(height: AppSpacing.lg),

            // Promo Code Section
            _buildPromoCodeSection(context),

            SizedBox(height: AppSpacing.lg),

            // Total
            _buildTotal(context),

            SizedBox(height: AppSpacing.lg),

            // Checkout Button
            _buildCheckoutButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildDragHandle() {
    return Container(
      width: 40.w,
      height: 4.h,
      decoration: BoxDecoration(
        color: AppColors.mediumGray,
        borderRadius: BorderRadius.circular(2.r),
      ),
    );
  }

  Widget _buildCostBreakdown(BuildContext context) {
    return Column(
      children: [
        _buildCostRow(
          context,
          'Subtotal',
          widget.subtotal,
          isSubtotal: true,
        ),
        SizedBox(height: AppSpacing.sm),
        _buildCostRow(
          context,
          'Tax',
          widget.tax,
        ),
        SizedBox(height: AppSpacing.sm),
        _buildCostRow(
          context,
          'Delivery Fee',
          widget.deliveryFee,
        ),
        if (widget.discount > 0) ...[
          SizedBox(height: AppSpacing.sm),
          _buildCostRow(
            context,
            'Discount',
            -widget.discount,
            isDiscount: true,
          ),
        ],
        SizedBox(height: AppSpacing.md),
        Divider(
          color: AppColors.lightGray,
          thickness: 1,
        ),
      ],
    );
  }

  Widget _buildCostRow(
    BuildContext context,
    String label,
    double amount, {
    bool isSubtotal = false,
    bool isDiscount = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: isSubtotal ? AppColors.darkGray : AppColors.mediumGray,
                fontWeight: isSubtotal ? FontWeight.w600 : FontWeight.normal,
              ),
        ),
        Text(
          isDiscount
              ? '-\$${amount.abs().toStringAsFixed(2)}'
              : '\$${amount.toStringAsFixed(2)}',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: isDiscount
                    ? AppColors.successGreen
                    : isSubtotal
                        ? AppColors.darkGray
                        : AppColors.mediumGray,
                fontWeight: isSubtotal ? FontWeight.w600 : FontWeight.normal,
              ),
        ),
      ],
    );
  }

  Widget _buildPromoCodeSection(BuildContext context) {
    return Column(
      children: [
        if (!_showPromoField) ...[
          // Show Promo Code Button
          GestureDetector(
            onTap: () {
              setState(() {
                _showPromoField = true;
              });
            },
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.sm,
              ),
              decoration: BoxDecoration(
                color: AppColors.primaryOrange.withOpacity(0.1),
                borderRadius: AppRadius.borderMd,
                border: Border.all(
                  color: AppColors.primaryOrange.withOpacity(0.3),
                  width: 1,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    HugeIcons.strokeRoundedTicket01,
                    size: 16.sp,
                    color: AppColors.primaryOrange,
                  ),
                  SizedBox(width: AppSpacing.sm),
                  Text(
                    'Have a promo code?',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.primaryOrange,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ],
              ),
            ),
          ),
        ] else ...[
          // Promo Code Input Field
          Row(
            children: [
              Expanded(
                child: AppTextField(
                  controller: _promoController,
                  hintText: 'Enter promo code',
                ),
              ),
              SizedBox(width: AppSpacing.sm),
              GestureDetector(
                onTap: _isApplyingPromo ? null : _applyPromoCode,
                child: Container(
                  padding: EdgeInsets.all(AppSpacing.md),
                  decoration: BoxDecoration(
                    color: _isApplyingPromo
                        ? AppColors.mediumGray
                        : AppColors.primaryOrange,
                    borderRadius: AppRadius.borderMd,
                  ),
                  child: _isApplyingPromo
                      ? SizedBox(
                          width: 16.w,
                          height: 16.w,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              AppColors.white,
                            ),
                          ),
                        )
                      : Text(
                          'Apply',
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: AppColors.white,
                                    fontWeight: FontWeight.w600,
                                  ),
                        ),
                ),
              ),
            ],
          ),

          // Applied Promo Code Display
          if (widget.promoCode != null && widget.discount > 0) ...[
            SizedBox(height: AppSpacing.sm),
            Container(
              padding: EdgeInsets.all(AppSpacing.sm),
              decoration: BoxDecoration(
                color: AppColors.successGreen.withOpacity(0.1),
                borderRadius: AppRadius.borderSm,
                border: Border.all(
                  color: AppColors.successGreen.withOpacity(0.3),
                  width: 1,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    HugeIcons.strokeRoundedCheckmarkCircle02,
                    size: 16.sp,
                    color: AppColors.successGreen,
                  ),
                  SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Text(
                      'Promo code "${widget.promoCode}" applied!',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.successGreen,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ),
                  GestureDetector(
                    onTap: _removePromoCode,
                    child: Icon(
                      HugeIcons.strokeRoundedCancel01,
                      size: 16.sp,
                      color: AppColors.successGreen,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ],
    );
  }

  Widget _buildTotal(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.primaryOrange.withOpacity(0.1),
        borderRadius: AppRadius.borderMd,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Total',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColors.darkGray,
                  fontWeight: FontWeight.w700,
                ),
          ),
          Text(
            '\$${total.toStringAsFixed(2)}',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColors.primaryOrange,
                  fontWeight: FontWeight.w700,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildCheckoutButton() {
    return AppButton(
      label: widget.isLoading ? 'Processing...' : 'Proceed to Checkout',
      onPressed: widget.isLoading ? null : widget.onCheckout,
      isLoading: widget.isLoading,
      backgroundColor: AppColors.primaryOrange,
      textColor: AppColors.white,
    );
  }

  void _applyPromoCode() {
    final promoCode = _promoController.text.trim().toUpperCase();
    if (promoCode.isEmpty) return;

    setState(() {
      _isApplyingPromo = true;
    });

    // Simulate API call delay
    Future.delayed(const Duration(milliseconds: 800), () {
      if (mounted) {
        setState(() {
          _isApplyingPromo = false;
        });
        widget.onPromoCodeApplied(promoCode);
      }
    });
  }

  void _removePromoCode() {
    setState(() {
      _promoController.clear();
      _showPromoField = false;
    });
    widget.onPromoCodeApplied('');
  }
}
