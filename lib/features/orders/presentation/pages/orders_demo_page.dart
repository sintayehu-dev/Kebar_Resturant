import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/presentation/widgets/app_button.dart';
import '../../infrastructure/datasources/mock_orders_data_source.dart';
import '../../domain/entities/order.dart';
import 'order_history_page.dart';
import 'order_detail_page.dart';

/// Demo page to showcase the Orders feature components
class OrdersDemoPage extends StatelessWidget {
  const OrdersDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    final mockOrders = MockOrdersDataSource.getMockOrders();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Orders Demo'),
        backgroundColor: Colors.white,
        foregroundColor: AppColors.darkGray,
        elevation: 0,
      ),
      body: Padding(
        padding: AppSpacing.paddingMd,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Orders Feature Components',
              style: TextStyle(
                fontSize: 24.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.darkGray,
              ),
            ),
            SizedBox(height: AppSpacing.lg),
            AppButton(
              label: 'View Order History',
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => const OrderHistoryPage(),
                  ),
                );
              },
              backgroundColor: AppColors.primaryOrange,
            ),
            SizedBox(height: AppSpacing.md),
            AppButton(
              label: 'View Sample Order Detail',
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => OrderDetailPage(
                      order: mockOrders.first,
                      onCancel: mockOrders.first.status.canCancel
                          ? () => _showSnackBar(context, 'Order cancelled')
                          : null,
                      onReorder: mockOrders.first.status.canReorder
                          ? () => _showSnackBar(context, 'Reordering...')
                          : null,
                      onContactRestaurant: () =>
                          _showSnackBar(context, 'Calling restaurant...'),
                    ),
                  ),
                );
              },
              backgroundColor: AppColors.infoBlue,
            ),
            SizedBox(height: AppSpacing.xl),
            Text(
              'Features Implemented:',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.darkGray,
              ),
            ),
            SizedBox(height: AppSpacing.sm),
            _buildFeatureItem('✅ OrderTile with status indicators'),
            _buildFeatureItem('✅ OrderDetailPage with status timeline'),
            _buildFeatureItem('✅ OrderHistoryPage with filtering'),
            _buildFeatureItem('✅ Color-coded status indicators'),
            _buildFeatureItem('✅ Reorder functionality for completed orders'),
            _buildFeatureItem('✅ Pull-to-refresh for order updates'),
            _buildFeatureItem('✅ Date grouping (Today, Yesterday, etc.)'),
            _buildFeatureItem('✅ Mock data integration'),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureItem(String text) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 2.h),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 14.sp,
          color: AppColors.mediumGray,
        ),
      ),
    );
  }

  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.primaryOrange,
      ),
    );
  }
}
