import 'package:flutter/material.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/invoice_item.dart';

/// A widget that displays an invoice item in a clean, professional format
/// suitable for invoices and receipts
class InvoiceTile extends StatelessWidget {
  const InvoiceTile({
    super.key,
    required this.item,
  });

  final InvoiceItem item;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: AppSpacing.xs,
        horizontal: AppSpacing.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Main item row with name, quantity, unit price, and total
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Item name and customizations
              Expanded(
                flex: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name,
                      style: textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                        color: AppColors.deepBrown,
                      ),
                    ),
                    if (item.customizations.isNotEmpty) ...[
                      SizedBox(height: AppSpacing.xs / 2),
                      Text(
                        item.customizationsText,
                        style: textTheme.bodySmall?.copyWith(
                          color: AppColors.mediumGray,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
                  ],
                ),
              ),

              // Quantity
              Expanded(
                flex: 1,
                child: Text(
                  '${item.quantity}x',
                  textAlign: TextAlign.center,
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.deepBrown,
                  ),
                ),
              ),

              // Unit price
              Expanded(
                flex: 1,
                child: Text(
                  '\$${item.unitPrice.toStringAsFixed(2)}',
                  textAlign: TextAlign.right,
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.deepBrown,
                  ),
                ),
              ),

              SizedBox(width: AppSpacing.sm),

              // Total price
              Expanded(
                flex: 1,
                child: Text(
                  '\$${item.totalPrice.toStringAsFixed(2)}',
                  textAlign: TextAlign.right,
                  style: textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.deepBrown,
                  ),
                ),
              ),
            ],
          ),

          // Subtle divider line
          Container(
            margin: EdgeInsets.only(top: AppSpacing.xs),
            height: 0.5,
            color: AppColors.lightGray,
          ),
        ],
      ),
    );
  }
}
