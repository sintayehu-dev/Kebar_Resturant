import 'package:flutter/material.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_colors.dart';

/// A widget that displays the invoice header with restaurant branding,
/// contact information, and invoice metadata
class InvoiceHeader extends StatelessWidget {
  const InvoiceHeader({
    super.key,
    required this.invoiceNumber,
    required this.invoiceDate,
    this.tableNumber,
    this.restaurantName = 'Kebar Restaurant',
    this.restaurantAddress = '123 Main Street, City',
    this.restaurantPhone = '+1 (555) 123-4567',
    this.restaurantEmail = 'info@kebarrestaurant.com',
  });

  final String invoiceNumber;
  final DateTime invoiceDate;
  final int? tableNumber;
  final String restaurantName;
  final String restaurantAddress;
  final String restaurantPhone;
  final String restaurantEmail;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    return Container(
      padding: EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceColor,
        border: Border(
          bottom: BorderSide(
            color: AppColors.lightGray,
            width: 1.0,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Restaurant branding section
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Restaurant logo placeholder
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: AppColors.primaryOrange,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.restaurant,
                  color: AppColors.white,
                  size: 32,
                ),
              ),

              SizedBox(width: AppSpacing.md),

              // Restaurant info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      restaurantName,
                      style: textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryOrange,
                      ),
                    ),
                    SizedBox(height: AppSpacing.xs),
                    Text(
                      restaurantAddress,
                      style: textTheme.bodySmall?.copyWith(
                        color: AppColors.deepBrown,
                      ),
                    ),
                    SizedBox(height: AppSpacing.xs / 2),
                    Text(
                      restaurantPhone,
                      style: textTheme.bodySmall?.copyWith(
                        color: AppColors.deepBrown,
                      ),
                    ),
                    SizedBox(height: AppSpacing.xs / 2),
                    Text(
                      restaurantEmail,
                      style: textTheme.bodySmall?.copyWith(
                        color: AppColors.deepBrown,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: AppSpacing.lg),

          // Invoice metadata section
          Container(
            padding: EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: AppColors.lightGray.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              children: [
                // Invoice title
                Text(
                  'INVOICE',
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.deepBrown,
                    letterSpacing: 2.0,
                  ),
                ),

                SizedBox(height: AppSpacing.md),

                // Invoice details in two columns
                Row(
                  children: [
                    // Left column
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildMetadataRow(
                            'Invoice #:',
                            invoiceNumber,
                            textTheme,
                          ),
                          SizedBox(height: AppSpacing.sm),
                          _buildMetadataRow(
                            'Date:',
                            _formatDate(invoiceDate),
                            textTheme,
                          ),
                        ],
                      ),
                    ),

                    // Right column
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (tableNumber != null) ...[
                            _buildMetadataRow(
                              'Table #:',
                              tableNumber.toString(),
                              textTheme,
                            ),
                            SizedBox(height: AppSpacing.sm),
                          ],
                          _buildMetadataRow(
                            'Time:',
                            _formatTime(invoiceDate),
                            textTheme,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetadataRow(
    String label,
    String value,
    TextTheme textTheme,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 80,
          child: Text(
            label,
            style: textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColors.mediumGray,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: textTheme.bodySmall?.copyWith(
              color: AppColors.deepBrown,
            ),
          ),
        ),
      ],
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
  }

  String _formatTime(DateTime date) {
    final hour = date.hour > 12 ? date.hour - 12 : date.hour;
    final period = date.hour >= 12 ? 'PM' : 'AM';
    return '${hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')} $period';
  }
}
