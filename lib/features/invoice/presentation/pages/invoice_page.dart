import 'package:flutter/material.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/invoice.dart';
import '../widgets/invoice_header.dart';
import '../widgets/invoice_tile.dart';

/// A page that displays a complete invoice with a clean, printable layout
class InvoicePage extends StatelessWidget {
  const InvoicePage({
    super.key,
    required this.invoice,
  });

  final Invoice invoice;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: Text('Invoice ${invoice.invoiceNumber}'),
        backgroundColor: AppColors.surfaceColor,
        foregroundColor: AppColors.deepBrown,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () => _showPrintOptions(context),
            icon: const Icon(Icons.print),
            tooltip: 'Print Invoice',
          ),
          IconButton(
            onPressed: () => _shareInvoice(context),
            icon: const Icon(Icons.share),
            tooltip: 'Share Invoice',
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Container(
          color: AppColors.white,
          child: Column(
            children: [
              // Invoice Header
              InvoiceHeader(
                invoiceNumber: invoice.invoiceNumber,
                invoiceDate: invoice.invoiceDate,
                tableNumber: invoice.tableNumber,
                restaurantName: invoice.restaurantName,
                restaurantAddress: invoice.restaurantAddress,
                restaurantPhone: invoice.restaurantPhone,
                restaurantEmail: invoice.restaurantEmail,
              ),

              // Items section
              Container(
                padding: EdgeInsets.all(AppSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Items header
                    Container(
                      padding: EdgeInsets.symmetric(
                        vertical: AppSpacing.sm,
                        horizontal: AppSpacing.sm,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primaryOrange.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 3,
                            child: Text(
                              'Item',
                              style: textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: AppColors.deepBrown,
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text(
                              'Qty',
                              textAlign: TextAlign.center,
                              style: textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: AppColors.deepBrown,
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text(
                              'Price',
                              textAlign: TextAlign.right,
                              style: textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: AppColors.deepBrown,
                              ),
                            ),
                          ),
                          SizedBox(width: AppSpacing.sm),
                          Expanded(
                            flex: 1,
                            child: Text(
                              'Total',
                              textAlign: TextAlign.right,
                              style: textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: AppColors.deepBrown,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: AppSpacing.sm),

                    // Invoice items
                    ...invoice.items.map((item) => InvoiceTile(item: item)),

                    SizedBox(height: AppSpacing.lg),

                    // Payment summary
                    _buildPaymentSummary(textTheme),

                    SizedBox(height: AppSpacing.xl),

                    // Payment method (if available)
                    if (invoice.paymentMethod != null) ...[
                      _buildPaymentMethod(textTheme),
                      SizedBox(height: AppSpacing.lg),
                    ],

                    // Thank you message
                    _buildThankYouMessage(textTheme),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPaymentSummary(TextTheme textTheme) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.lightGray.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: AppColors.lightGray,
          width: 1,
        ),
      ),
      child: Column(
        children: [
          // Subtotal
          _buildSummaryRow(
            'Subtotal:',
            '\$${invoice.subtotal.toStringAsFixed(2)}',
            textTheme.bodyMedium,
          ),

          SizedBox(height: AppSpacing.sm),

          // Tax
          _buildSummaryRow(
            'Tax (${invoice.taxRate.toStringAsFixed(1)}%):',
            '\$${invoice.taxAmount.toStringAsFixed(2)}',
            textTheme.bodyMedium,
          ),

          SizedBox(height: AppSpacing.sm),

          // Divider
          Container(
            height: 1,
            color: AppColors.mediumGray,
          ),

          SizedBox(height: AppSpacing.sm),

          // Total
          _buildSummaryRow(
            'Total:',
            '\$${invoice.totalAmount.toStringAsFixed(2)}',
            textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: AppColors.primaryOrange,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, TextStyle? style) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: style),
        Text(value, style: style),
      ],
    );
  }

  Widget _buildPaymentMethod(TextTheme textTheme) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceColor,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: AppColors.lightGray,
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.payment,
            color: AppColors.primaryOrange,
            size: 20,
          ),
          SizedBox(width: AppSpacing.sm),
          Text(
            'Payment Method: ',
            style: textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w500,
              color: AppColors.deepBrown,
            ),
          ),
          Text(
            invoice.paymentMethod!,
            style: textTheme.bodyMedium?.copyWith(
              color: AppColors.deepBrown,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildThankYouMessage(TextTheme textTheme) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.primaryOrange.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.primaryOrange.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Icon(
            Icons.favorite,
            color: AppColors.primaryOrange,
            size: 32,
          ),
          SizedBox(height: AppSpacing.sm),
          Text(
            'Thank You!',
            style: textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: AppColors.primaryOrange,
            ),
          ),
          SizedBox(height: AppSpacing.xs),
          Text(
            'We appreciate your business and hope you enjoyed your dining experience at ${invoice.restaurantName}.',
            textAlign: TextAlign.center,
            style: textTheme.bodyMedium?.copyWith(
              color: AppColors.deepBrown,
            ),
          ),
          SizedBox(height: AppSpacing.sm),
          Text(
            'Please visit us again soon!',
            style: textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w500,
              color: AppColors.primaryOrange,
            ),
          ),
        ],
      ),
    );
  }

  void _showPrintOptions(BuildContext context) {
    // TODO: Implement print functionality
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Print functionality will be implemented'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _shareInvoice(BuildContext context) {
    // TODO: Implement share functionality
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Share functionality will be implemented'),
        duration: Duration(seconds: 2),
      ),
    );
  }
}
