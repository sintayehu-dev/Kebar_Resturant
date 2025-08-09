import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:intl/intl.dart';
import 'package:timeline_tile/timeline_tile.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_radius.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/presentation/widgets/app_button.dart';
import '../../domain/entities/order.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/route_name.dart';
import '../../../invoice/domain/entities/invoice.dart';
import '../../../invoice/domain/entities/invoice_item.dart';

/// OrderDetailPage displaying detailed order information with status timeline
class OrderDetailPage extends StatelessWidget {
  const OrderDetailPage({
    super.key,
    required this.order,
    this.onCancel,
    this.onReorder,
    this.onContactRestaurant,
  });

  final Order order;
  final VoidCallback? onCancel;
  final VoidCallback? onReorder;
  final VoidCallback? onContactRestaurant;

  Invoice _buildInvoiceFromOrder() {
    return Invoice(
      id: 'inv_${order.id}',
      invoiceNumber: 'INV-${order.orderNumber}',
      invoiceDate: order.actualDeliveryTime ?? order.orderDate,
      items: order.items
          .map(
            (item) => InvoiceItem(
              name: item.foodItem.name,
              quantity: item.quantity,
              unitPrice: item.foodItem.price,
              customizations: item.customizations,
            ),
          )
          .toList(),
      subtotal: order.subtotal,
      taxAmount: order.taxAmount,
      totalAmount: order.totalAmount,
      tableNumber: order.tableNumber,
      paymentMethod: order.paymentMethod,
      restaurantName: order.restaurantName,
      restaurantAddress: order.restaurantAddress,
      restaurantPhone: order.restaurantPhone,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGray,
      appBar: AppBar(
        title: Text('Order #${order.orderNumber}'),
        backgroundColor: Colors.white,
        foregroundColor: AppColors.darkGray,
        elevation: 0,
        actions: [
          if (onContactRestaurant != null)
            IconButton(
              onPressed: onContactRestaurant,
              icon: const Icon(HugeIcons.strokeRoundedCall),
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildStatusTimeline(),
            SizedBox(height: AppSpacing.lg),
            _buildRestaurantInfo(),
            SizedBox(height: AppSpacing.lg),
            _buildOrderItems(),
            SizedBox(height: AppSpacing.lg),
            _buildPaymentSummary(),
            if (order.specialInstructions != null) ...[
              SizedBox(height: AppSpacing.lg),
              _buildSpecialInstructions(),
            ],
            SizedBox(height: AppSpacing.xl),
            _buildActionButtons(context),
            SizedBox(height: AppSpacing.lg),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusTimeline() {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: AppRadius.card),
      child: Padding(
        padding: AppSpacing.paddingMd,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Order Status',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.darkGray,
              ),
            ),
            SizedBox(height: AppSpacing.md),
            _buildTimelineItems(),
          ],
        ),
      ),
    );
  }

  Widget _buildTimelineItems() {
    final statuses = [
      OrderStatus.pending,
      OrderStatus.confirmed,
      OrderStatus.preparing,
      OrderStatus.ready,
      OrderStatus.delivered,
    ];

    // Handle cancelled orders
    if (order.status == OrderStatus.cancelled) {
      return _buildCancelledTimeline();
    }

    return Column(
      children: statuses.asMap().entries.map((entry) {
        final index = entry.key;
        final status = entry.value;
        final isCompleted = _isStatusCompleted(status);
        final isCurrent = status == order.status;
        final isLast = index == statuses.length - 1;

        return TimelineTile(
          alignment: TimelineAlign.manual,
          lineXY: 0.1,
          isFirst: index == 0,
          isLast: isLast,
          indicatorStyle: IndicatorStyle(
            width: 24.w,
            height: 24.h,
            indicator: Container(
              decoration: BoxDecoration(
                color: isCompleted || isCurrent
                    ? _getStatusColor(status)
                    : AppColors.lightGray,
                shape: BoxShape.circle,
                border: Border.all(
                  color: isCompleted || isCurrent
                      ? _getStatusColor(status)
                      : AppColors.mediumGray,
                  width: 2,
                ),
              ),
              child: Icon(
                _getStatusIcon(status),
                size: 12.sp,
                color: isCompleted || isCurrent
                    ? Colors.white
                    : AppColors.mediumGray,
              ),
            ),
          ),
          beforeLineStyle: LineStyle(
            color: isCompleted ? _getStatusColor(status) : AppColors.lightGray,
            thickness: 2,
          ),
          endChild: Padding(
            padding: EdgeInsets.only(
              left: AppSpacing.md,
              bottom: AppSpacing.md,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  status.displayName,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: isCurrent ? FontWeight.w600 : FontWeight.w500,
                    color: isCompleted || isCurrent
                        ? AppColors.darkGray
                        : AppColors.mediumGray,
                  ),
                ),
                if (isCurrent && order.estimatedDeliveryTime != null)
                  Text(
                    'Est. ${DateFormat('hh:mm a').format(order.estimatedDeliveryTime!)}',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: AppColors.mediumGray,
                    ),
                  ),
                if (isCompleted &&
                    status == OrderStatus.delivered &&
                    order.actualDeliveryTime != null)
                  Text(
                    'Completed at ${DateFormat('hh:mm a').format(order.actualDeliveryTime!)}',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: AppColors.successGreen,
                    ),
                  ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildCancelledTimeline() {
    return TimelineTile(
      alignment: TimelineAlign.manual,
      lineXY: 0.1,
      isFirst: true,
      isLast: true,
      indicatorStyle: IndicatorStyle(
        width: 24.w,
        height: 24.h,
        indicator: Container(
          decoration: BoxDecoration(
            color: AppColors.errorRed,
            shape: BoxShape.circle,
          ),
          child: Icon(
            HugeIcons.strokeRoundedCancel01,
            size: 12.sp,
            color: Colors.white,
          ),
        ),
      ),
      endChild: Padding(
        padding: EdgeInsets.only(left: AppSpacing.md),
        child: Text(
          'Order Cancelled',
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.errorRed,
          ),
        ),
      ),
    );
  }

  Widget _buildRestaurantInfo() {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: AppRadius.card),
      child: Padding(
        padding: AppSpacing.paddingMd,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Restaurant Information',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.darkGray,
              ),
            ),
            SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Icon(
                  HugeIcons.strokeRoundedRestaurant02,
                  size: 20.sp,
                  color: AppColors.primaryOrange,
                ),
                SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        order.restaurantName,
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.darkGray,
                        ),
                      ),
                      Text(
                        order.restaurantAddress,
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: AppColors.mediumGray,
                        ),
                      ),
                      Text(
                        order.restaurantPhone,
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: AppColors.mediumGray,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (order.tableNumber != null) ...[
              SizedBox(height: AppSpacing.sm),
              Row(
                children: [
                  Icon(
                    HugeIcons.strokeRoundedChair01,
                    size: 20.sp,
                    color: AppColors.primaryOrange,
                  ),
                  SizedBox(width: AppSpacing.sm),
                  Text(
                    'Table ${order.tableNumber}',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.darkGray,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildOrderItems() {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: AppRadius.card),
      child: Padding(
        padding: AppSpacing.paddingMd,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Order Items',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.darkGray,
              ),
            ),
            SizedBox(height: AppSpacing.md),
            ...order.items.map((item) => _buildOrderItem(item)),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderItem(item) {
    return Padding(
      padding: EdgeInsets.only(bottom: AppSpacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 50.w,
            height: 50.h,
            decoration: BoxDecoration(
              color: AppColors.lightGray,
              borderRadius: AppRadius.borderSm,
            ),
            child: Icon(
              HugeIcons.strokeRoundedRestaurant01,
              color: AppColors.mediumGray,
              size: 24.sp,
            ),
          ),
          SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.foodItem.name,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.darkGray,
                  ),
                ),
                if (item.customizations.isNotEmpty)
                  Text(
                    item.customizations.join(', '),
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: AppColors.mediumGray,
                    ),
                  ),
                if (item.specialInstructions != null)
                  Text(
                    'Note: ${item.specialInstructions}',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: AppColors.mediumGray,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'x${item.quantity}',
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.mediumGray,
                ),
              ),
              Text(
                '\$${item.totalPrice.toStringAsFixed(2)}',
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.darkGray,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentSummary() {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: AppRadius.card),
      child: Padding(
        padding: AppSpacing.paddingMd,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Payment Summary',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.darkGray,
              ),
            ),
            SizedBox(height: AppSpacing.md),
            _buildSummaryRow('Subtotal', order.subtotal),
            _buildSummaryRow('Tax', order.taxAmount),
            Divider(color: AppColors.lightGray),
            _buildSummaryRow('Total', order.totalAmount, isTotal: true),
            if (order.paymentMethod != null) ...[
              SizedBox(height: AppSpacing.sm),
              Row(
                children: [
                  Icon(
                    HugeIcons.strokeRoundedCreditCard,
                    size: 16.sp,
                    color: AppColors.mediumGray,
                  ),
                  SizedBox(width: AppSpacing.xs),
                  Text(
                    'Paid with ${order.paymentMethod}',
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: AppColors.mediumGray,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, double amount, {bool isTotal = false}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 2.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: isTotal ? 16.sp : 14.sp,
              fontWeight: isTotal ? FontWeight.w600 : FontWeight.w500,
              color: AppColors.darkGray,
            ),
          ),
          Text(
            '\$${amount.toStringAsFixed(2)}',
            style: TextStyle(
              fontSize: isTotal ? 16.sp : 14.sp,
              fontWeight: isTotal ? FontWeight.w700 : FontWeight.w500,
              color: isTotal ? AppColors.primaryOrange : AppColors.darkGray,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSpecialInstructions() {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: AppRadius.card),
      child: Padding(
        padding: AppSpacing.paddingMd,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Special Instructions',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.darkGray,
              ),
            ),
            SizedBox(height: AppSpacing.sm),
            Text(
              order.specialInstructions!,
              style: TextStyle(
                fontSize: 14.sp,
                color: AppColors.mediumGray,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Column(
      children: [
        if (order.status.canCancel && onCancel != null)
          SizedBox(
            width: double.infinity,
            child: AppButton(
              label: 'Cancel Order',
              onPressed: onCancel!,
              backgroundColor: AppColors.errorRed,
            ),
          ),
        if (order.status.canReorder && onReorder != null) ...[
          if (order.status.canCancel) SizedBox(height: AppSpacing.sm),
          SizedBox(
            width: double.infinity,
            child: AppButton(
              label: 'Reorder',
              onPressed: onReorder!,
              backgroundColor: AppColors.primaryOrange,
            ),
          ),
        ],
        if (order.status == OrderStatus.delivered) ...[
          SizedBox(height: AppSpacing.sm),
          SizedBox(
            width: double.infinity,
            child: AppButton(
              label: 'View Invoice',
              onPressed: () {
                final invoice = _buildInvoiceFromOrder();
                context.goNamed(
                  RouteName.invoice,
                  pathParameters: {'invoiceId': invoice.id},
                  extra: {'invoice': invoice},
                );
              },
            ),
          ),
        ],
      ],
    );
  }

  bool _isStatusCompleted(OrderStatus status) {
    final statusOrder = [
      OrderStatus.pending,
      OrderStatus.confirmed,
      OrderStatus.preparing,
      OrderStatus.ready,
      OrderStatus.delivered,
    ];

    final currentIndex = statusOrder.indexOf(order.status);
    final statusIndex = statusOrder.indexOf(status);

    return statusIndex < currentIndex;
  }

  Color _getStatusColor(OrderStatus status) {
    switch (status) {
      case OrderStatus.pending:
        return AppColors.warningOrange;
      case OrderStatus.confirmed:
        return AppColors.infoBlue;
      case OrderStatus.preparing:
        return AppColors.warmYellow;
      case OrderStatus.ready:
        return AppColors.successGreen;
      case OrderStatus.delivered:
        return AppColors.successGreen;
      case OrderStatus.cancelled:
        return AppColors.errorRed;
    }
  }

  IconData _getStatusIcon(OrderStatus status) {
    switch (status) {
      case OrderStatus.pending:
        return HugeIcons.strokeRoundedClock01;
      case OrderStatus.confirmed:
        return HugeIcons.strokeRoundedCheckmarkCircle01;
      case OrderStatus.preparing:
        return HugeIcons.strokeRoundedChefHat;
      case OrderStatus.ready:
        return HugeIcons.strokeRoundedCheckmarkBadge01;
      case OrderStatus.delivered:
        return HugeIcons.strokeRoundedDeliveryTruck01;
      case OrderStatus.cancelled:
        return HugeIcons.strokeRoundedCancel01;
    }
  }
}
