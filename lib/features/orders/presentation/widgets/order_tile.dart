import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_radius.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/order.dart';

/// OrderTile widget displaying order information with status indicators
class OrderTile extends StatelessWidget {
  const OrderTile({
    super.key,
    required this.order,
    required this.onTap,
    this.onReorder,
  });

  final Order order;
  final VoidCallback onTap;
  final VoidCallback? onReorder;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.card,
      ),
      elevation: 2,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.card,
        child: Padding(
          padding: AppSpacing.paddingMd,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              SizedBox(height: AppSpacing.sm),
              _buildOrderInfo(),
              SizedBox(height: AppSpacing.sm),
              _buildFooter(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Order #${order.orderNumber}',
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.darkGray,
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                DateFormat('MMM dd, yyyy • hh:mm a').format(order.orderDate),
                style: TextStyle(
                  fontSize: 12.sp,
                  color: AppColors.mediumGray,
                ),
              ),
            ],
          ),
        ),
        _buildStatusBadge(),
      ],
    );
  }

  Widget _buildStatusBadge() {
    final statusColor = _getStatusColor(order.status);
    final statusIcon = _getStatusIcon(order.status);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: statusColor.withOpacity(0.1),
        borderRadius: AppRadius.badge,
        border: Border.all(
          color: statusColor.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            statusIcon,
            size: 14.sp,
            color: statusColor,
          ),
          SizedBox(width: 4.w),
          Text(
            order.status.displayName,
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
              color: statusColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderInfo() {
    return Row(
      children: [
        Icon(
          order.tableNumber != null
              ? HugeIcons.strokeRoundedRestaurant02
              : HugeIcons.strokeRoundedDeliveryTruck01,
          size: 16.sp,
          color: AppColors.mediumGray,
        ),
        SizedBox(width: AppSpacing.xs),
        Text(
          order.tableNumber != null ? 'Table ${order.tableNumber}' : 'Delivery',
          style: TextStyle(
            fontSize: 14.sp,
            color: AppColors.mediumGray,
          ),
        ),
        SizedBox(width: AppSpacing.md),
        Icon(
          HugeIcons.strokeRoundedShoppingBag01,
          size: 16.sp,
          color: AppColors.mediumGray,
        ),
        SizedBox(width: AppSpacing.xs),
        Text(
          '${order.itemCount} ${order.itemCount == 1 ? 'item' : 'items'}',
          style: TextStyle(
            fontSize: 14.sp,
            color: AppColors.mediumGray,
          ),
        ),
      ],
    );
  }

  Widget _buildFooter() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          '\$${order.totalAmount.toStringAsFixed(2)}',
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w700,
            color: AppColors.primaryOrange,
          ),
        ),
        if (order.status.canReorder && onReorder != null) _buildReorderButton(),
      ],
    );
  }

  Widget _buildReorderButton() {
    return OutlinedButton.icon(
      onPressed: onReorder,
      icon: Icon(
        HugeIcons.strokeRoundedRefresh,
        size: 16.sp,
      ),
      label: Text(
        'Reorder',
        style: TextStyle(fontSize: 12.sp),
      ),
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.primaryOrange,
        side: const BorderSide(color: AppColors.primaryOrange),
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.button,
        ),
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.xs,
        ),
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
    );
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
