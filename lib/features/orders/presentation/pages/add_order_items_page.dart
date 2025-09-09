import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import 'package:kebar_restaurant/core/constants/app_radius.dart';
import 'package:kebar_restaurant/core/constants/app_spacing.dart';
import 'package:kebar_restaurant/core/presentation/widgets/app_button.dart';
import 'package:kebar_restaurant/core/theme/app_colors.dart';
import 'package:kebar_restaurant/features/cart/domain/entities/cart_item.dart';
import 'package:kebar_restaurant/features/cart/domain/services/cart_service.dart';
import 'package:kebar_restaurant/features/orders/application/bloc/order_bloc.dart';

class AddOrderItemsPage extends StatefulWidget {
  const AddOrderItemsPage({super.key, required this.orderId, required this.items});

  final String orderId;
  final List<CartItem>? items;

  @override
  State<AddOrderItemsPage> createState() => _AddOrderItemsPageState();
}

class _AddOrderItemsPageState extends State<AddOrderItemsPage> {
  bool _submitting = false;

  @override
  Widget build(BuildContext context) {
    final items = (widget.items ?? <CartItem>[]);
    final total = items.fold<double>(0, (sum, i) => sum + i.totalPrice);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Items to Order'),
        backgroundColor: AppColors.white,
        foregroundColor: AppColors.darkGray,
        elevation: 0,
      ),
      backgroundColor: AppColors.surfaceColor,
      body: Column(
        children: [
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.all(AppSpacing.md),
              itemCount: items.length,
              separatorBuilder: (_, __) => SizedBox(height: AppSpacing.sm),
              itemBuilder: (context, index) {
                final item = items[index];
                return Container(
                  padding: EdgeInsets.all(AppSpacing.md),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: AppRadius.borderMd,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.foodItem.name,
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.darkGray,
                                  ),
                            ),
                            SizedBox(height: 6.h),
                            Text(
                              'Qty: ${item.quantity}',
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.mediumGray),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        '\$${item.totalPrice.toStringAsFixed(2)}',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: AppColors.darkGray,
                            ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          Container(
            padding: EdgeInsets.all(AppSpacing.lg),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: AppRadius.topOnly,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 8,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Items: ${items.length}'),
                    Text('Total: \$${total.toStringAsFixed(2)}'),
                  ],
                ),
                SizedBox(height: AppSpacing.md),
                SizedBox(
                  width: double.infinity,
                  child: AppButton(
                    label: _submitting ? 'Adding...' : 'Confirm and Add Items',
                    onPressed: _submitting || items.isEmpty ? null : () => _submit(items),
                    backgroundColor: AppColors.primaryOrange,
                    textColor: AppColors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _submit(List<CartItem> items) async {
    setState(() => _submitting = true);
    final bloc = context.read<OrderBloc>();
    final orderId = widget.orderId;

    for (final item in items) {
      bloc.add(OrderEvent.addOrderItemRequested(
        orderItemId: 'item-${DateTime.now().microsecondsSinceEpoch}',
        orderId: orderId,
        foodId: item.foodItem.id,
        quantity: item.quantity,
      ));
      await Future.delayed(const Duration(milliseconds: 100));
    }

    if (mounted) {
      setState(() => _submitting = false);
      // Clear cart completely after adding items to order
      CartService.clearCart();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Items added to order successfully'),
          backgroundColor: AppColors.successGreen,
        ),
      );
      context.go('/orderHistory');
    }
  }
}


