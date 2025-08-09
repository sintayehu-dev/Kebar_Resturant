import 'package:flutter/material.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_colors.dart';
import '../../infrastructure/datasources/mock_invoice_data_source.dart';
import 'invoice_page.dart';

/// Demo page to showcase invoice functionality with mock data
class InvoiceDemoPage extends StatelessWidget {
  const InvoiceDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final invoices = MockInvoiceDataSource.getAllInvoices();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Invoice Demo'),
        backgroundColor: AppColors.surfaceColor,
        foregroundColor: AppColors.deepBrown,
        elevation: 0,
      ),
      body: Container(
        color: AppColors.surfaceColor,
        child: ListView.builder(
          padding: EdgeInsets.all(AppSpacing.md),
          itemCount: invoices.length,
          itemBuilder: (context, index) {
            final invoice = invoices[index];
            return Card(
              margin: EdgeInsets.only(bottom: AppSpacing.md),
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: InkWell(
                onTap: () => _navigateToInvoice(context, invoice.id),
                borderRadius: BorderRadius.circular(12),
                child: Padding(
                  padding: EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Invoice header
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            invoice.invoiceNumber,
                            style: textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: AppColors.primaryOrange,
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: AppSpacing.sm,
                              vertical: AppSpacing.xs,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.primaryOrange
                                  .withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Text(
                              'Table ${invoice.tableNumber ?? 'N/A'}',
                              style: textTheme.bodySmall?.copyWith(
                                color: AppColors.primaryOrange,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: AppSpacing.sm),

                      // Invoice details
                      Row(
                        children: [
                          Icon(
                            Icons.calendar_today,
                            size: 16,
                            color: AppColors.mediumGray,
                          ),
                          SizedBox(width: AppSpacing.xs),
                          Text(
                            _formatDate(invoice.invoiceDate),
                            style: textTheme.bodySmall?.copyWith(
                              color: AppColors.mediumGray,
                            ),
                          ),
                          SizedBox(width: AppSpacing.md),
                          Icon(
                            Icons.access_time,
                            size: 16,
                            color: AppColors.mediumGray,
                          ),
                          SizedBox(width: AppSpacing.xs),
                          Text(
                            _formatTime(invoice.invoiceDate),
                            style: textTheme.bodySmall?.copyWith(
                              color: AppColors.mediumGray,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: AppSpacing.sm),

                      // Items summary
                      Text(
                        '${invoice.itemCount} items',
                        style: textTheme.bodyMedium?.copyWith(
                          color: AppColors.deepBrown,
                        ),
                      ),

                      SizedBox(height: AppSpacing.sm),

                      // Total and payment method
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          if (invoice.paymentMethod != null)
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: AppSpacing.sm,
                                vertical: AppSpacing.xs,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.successGreen
                                    .withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.payment,
                                    size: 14,
                                    color: AppColors.successGreen,
                                  ),
                                  SizedBox(width: AppSpacing.xs),
                                  Text(
                                    invoice.paymentMethod!,
                                    style: textTheme.bodySmall?.copyWith(
                                      color: AppColors.successGreen,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          Text(
                            '\$${invoice.totalAmount.toStringAsFixed(2)}',
                            style: textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: AppColors.deepBrown,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  void _navigateToInvoice(BuildContext context, String invoiceId) {
    final invoice = MockInvoiceDataSource.getInvoiceById(invoiceId);
    if (invoice != null) {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => InvoicePage(invoice: invoice),
        ),
      );
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
  }

  String _formatTime(DateTime date) {
    final hour =
        date.hour > 12 ? date.hour - 12 : (date.hour == 0 ? 12 : date.hour);
    final period = date.hour >= 12 ? 'PM' : 'AM';
    return '${hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')} $period';
  }
}
