import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_breakpoints.dart';
import '../../../../core/presentation/widgets/responsive_layout.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/presentation/widgets/app_button.dart';
import '../../domain/entities/cart_item.dart';
import '../../domain/services/cart_service.dart';
import '../../infrastructure/datasources/mock_cart_data_source.dart';
import '../widgets/cart_item_tile.dart';
import '../widgets/cart_summary.dart';
import 'package:kebar_restaurant/features/orders/application/bloc/order_bloc.dart';
import 'package:kebar_restaurant/features/table_reservation/application/bloc/table_bloc.dart';

/// Page that displays the user's cart with item management and checkout functionality
class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  List<CartItem> _cartItems = [];
  String? _appliedPromoCode;
  double _discount = 0.0;
  bool _isCheckingOut = false;

  @override
  void initState() {
    super.initState();
    _loadCartItems();
  }

  void _loadCartItems() {
    setState(() {
      _cartItems = MockCartDataSource.getCartItems();
    });
  }

  double get _subtotal => MockCartDataSource.getSubtotal();
  double get _tax => MockCartDataSource.calculateTax(_subtotal);
  double get _deliveryFee => MockCartDataSource.calculateDeliveryFee(_subtotal);

  @override
  Widget build(BuildContext context) {
    return BlocListener<OrderBloc, OrderState>(
      listenWhen: (prev, curr) => prev.isSubmitting != curr.isSubmitting || prev.hasError != curr.hasError || prev.createdOrder != curr.createdOrder,
      listener: (context, state) {
        setState(() {
          _isCheckingOut = state.isSubmitting;
        });
        if (!state.isSubmitting && state.hasError && state.errorMessage.isNotEmpty) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.errorMessage),
              backgroundColor: AppColors.errorRed,
            ),
          );
        }
        if (!state.isSubmitting && !state.hasError && state.createdOrder != null) {
          final createdOrderId = state.createdOrder!.orderId;
          final items = List<CartItem>.from(_cartItems);
          // Clear cart after order creation
          CartService.clearCart();
          _loadCartItems();
          context.go('/add-order-items', extra: {
            'orderId': createdOrderId,
            'items': items,
          });
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.surfaceColor,
        appBar: _buildAppBar(context),
        body: _cartItems.isEmpty ? _buildEmptyCart(context) : _buildCartContent(),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.white,
      elevation: 0,
      leading: IconButton(
        onPressed: () => context.pop(),
        icon: Icon(
          HugeIcons.strokeRoundedArrowLeft02,
          color: AppColors.darkGray,
          size: 24.sp,
        ),
      ),
      title: Text(
        'My Cart',
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: AppColors.darkGray,
              fontWeight: FontWeight.w700,
            ),
      ),
      centerTitle: true,
      actions: [
        if (_cartItems.isNotEmpty)
          IconButton(
            onPressed: _showClearCartDialog,
            icon: Icon(
              HugeIcons.strokeRoundedDelete02,
              color: AppColors.errorRed,
              size: 24.sp,
            ),
          ),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(
          height: 1,
          color: AppColors.lightGray,
        ),
      ),
    );
  }

  Widget _buildEmptyCart(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Empty Cart Illustration
            Container(
              width: 120.w,
              height: 120.w,
              decoration: BoxDecoration(
                color: AppColors.lightGray,
                borderRadius: BorderRadius.circular(60.r),
              ),
              child: Icon(
                HugeIcons.strokeRoundedShoppingCart01,
                size: 60.sp,
                color: AppColors.mediumGray,
              ),
            ),

            SizedBox(height: AppSpacing.xl),

            // Empty State Title
            Text(
              'Your cart is empty',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: AppColors.darkGray,
                    fontWeight: FontWeight.w700,
                  ),
              textAlign: TextAlign.center,
            ),

            SizedBox(height: AppSpacing.md),

            // Empty State Description
            Text(
              'Looks like you haven\'t added any items to your cart yet. Browse our delicious menu and add your favorites!',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppColors.mediumGray,
                    height: 1.5,
                  ),
              textAlign: TextAlign.center,
            ),

            SizedBox(height: AppSpacing.xl),

            // Browse Menu Button
            SizedBox(
              width: AppBreakpoints.responsive<double>(
                context,
                mobile: 200.w,
                tablet: 250.w,
                desktop: 300.w,
              ),
              child: AppButton(
                label: 'Browse Menu',
                onPressed: () {
                  // Navigate to menu page
                  context.go('/menu');
                },
                backgroundColor: AppColors.primaryOrange,
                textColor: AppColors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCartContent() {
    return ResponsiveLayout(
      mobile: Column(
        children: [
          // Cart Items List
          Expanded(
            child: ResponsiveContainer(
              child: ListView.builder(
                padding: EdgeInsets.all(AppSpacing.md),
                itemCount: _cartItems.length,
                itemBuilder: (context, index) {
                  final cartItem = _cartItems[index];
                  return CartItemTile(
                    cartItem: cartItem,
                    onQuantityChanged: (quantity) =>
                        _updateQuantity(cartItem.id, quantity),
                    onRemove: () => _removeItem(cartItem.id),
                  );
                },
              ),
            ),
          ),

          // Cart Summary (Sticky Footer)
          CartSummary(
            subtotal: _subtotal,
            tax: _tax,
            deliveryFee: _deliveryFee,
            discount: _discount,
            promoCode: _appliedPromoCode,
            onPromoCodeApplied: _applyPromoCode,
            onCheckout: _proceedToCheckout,
            isLoading: _isCheckingOut,
          ),
        ],
      ),
      tablet: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Cart Items List (Left side)
          Expanded(
            flex: 2,
            child: ResponsiveContainer(
              child: ListView.builder(
                padding: EdgeInsets.all(AppSpacing.md),
                itemCount: _cartItems.length,
                itemBuilder: (context, index) {
                  final cartItem = _cartItems[index];
                  return CartItemTile(
                    cartItem: cartItem,
                    onQuantityChanged: (quantity) =>
                        _updateQuantity(cartItem.id, quantity),
                    onRemove: () => _removeItem(cartItem.id),
                  );
                },
              ),
            ),
          ),

          // Cart Summary (Right side - sticky)
          SizedBox(
            width: 400,
            child: CartSummary(
              subtotal: _subtotal,
              tax: _tax,
              deliveryFee: _deliveryFee,
              discount: _discount,
              promoCode: _appliedPromoCode,
              onPromoCodeApplied: _applyPromoCode,
              onCheckout: _proceedToCheckout,
              isLoading: _isCheckingOut,
            ),
          ),
        ],
      ),
    );
  }

  void _updateQuantity(String itemId, int quantity) {
    MockCartDataSource.updateQuantity(itemId, quantity);
    _loadCartItems();
  }

  void _removeItem(String itemId) {
    MockCartDataSource.removeFromCart(itemId);
    _loadCartItems();

    // Show snackbar
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Item removed from cart'),
        backgroundColor: AppColors.darkGray,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.borderMd,
        ),
        action: SnackBarAction(
          label: 'Undo',
          textColor: AppColors.primaryOrange,
          onPressed: () {
            // In a real app, you would restore the item here
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content:
                    const Text('Undo functionality would be implemented here'),
                backgroundColor: AppColors.primaryOrange,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: AppRadius.borderMd,
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  void _applyPromoCode(String promoCode) {
    if (promoCode.isEmpty) {
      setState(() {
        _appliedPromoCode = null;
        _discount = 0.0;
      });
      return;
    }

    final discount = MockCartDataSource.applyPromoCode(promoCode);

    setState(() {
      if (discount > 0) {
        _appliedPromoCode = promoCode;
        _discount = discount;

        // Show success message
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
                'Promo code applied! You saved \$${discount.toStringAsFixed(2)}'),
            backgroundColor: AppColors.successGreen,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: AppRadius.borderMd,
            ),
          ),
        );
      } else {
        _appliedPromoCode = null;
        _discount = 0.0;

        // Show error message
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Invalid promo code. Please try again.'),
            backgroundColor: AppColors.errorRed,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: AppRadius.borderMd,
            ),
          ),
        );
      }
    });
  }

  void _proceedToCheckout() {
    if (_cartItems.isEmpty) return;
    setState(() => _isCheckingOut = true);

    final total = _subtotal - _discount + _tax + _deliveryFee;
    final generatedOrderId = 'order-${DateTime.now().millisecondsSinceEpoch}';
    print('[Cart] proceedToCheckout -> items:${_cartItems.length} total:${total.toStringAsFixed(2)} orderId:$generatedOrderId');

    // Try to get a table from TableBloc (available tables)
    TableBloc? tableBloc;
    try {
      tableBloc = context.read<TableBloc>();
    } catch (_) {
      tableBloc = null;
    }
    print('[Cart] TableBloc present: ${tableBloc != null}');

    if (tableBloc != null && tableBloc.state.tables.isNotEmpty) {
      final tableId = tableBloc.state.tables.first.tableId;
      print('[Cart] Using existing tables from TableBloc -> picked:$tableId count:${tableBloc.state.tables.length}');
      _dispatchCreateOrder(generatedOrderId, tableId, total);
      return;
    }

    if (tableBloc != null) {
      // fetch available tables then listen once for the first result (empty or not)
      print('[Cart] No tables in state. Dispatching fetchAvailableTables()');
      context.read<TableBloc>().add(const TableEvent.fetchAvailableTables());
      tableBloc.stream
          .firstWhere((s) => !s.isLoading) // Wait for loading to complete
          .timeout(const Duration(seconds: 10)) // Add timeout
          .then((s) {
        print('[Cart] Received available tables -> count:${s.tables.length}');
        if (s.tables.isNotEmpty) {
          final picked = s.tables.first.tableId;
          print('[Cart] Picked table -> $picked. Dispatching createOrder');
          _dispatchCreateOrder(generatedOrderId, picked, total);
        } else {
          // No available tables, show error message
          print('[Cart] No available tables found');
          setState(() => _isCheckingOut = false);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text('No available tables at the moment. All tables are currently occupied.'),
              backgroundColor: AppColors.errorRed,
              duration: const Duration(seconds: 4),
            ),
          );
        }
      }).catchError((error) {
        print('[Cart] Error fetching tables: $error');
        setState(() => _isCheckingOut = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Unable to check table availability. Please try again later.'),
            backgroundColor: AppColors.errorRed,
            duration: const Duration(seconds: 4),
          ),
        );
      });
      return;
    }

    // Fallback when TableBloc isn't available
    setState(() => _isCheckingOut = false);
    print('[Cart] TableBloc not found. Showing snackbar error.');
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('No tables available; open Tables and try again'),
        backgroundColor: AppColors.errorRed,
      ),
    );
  }

  void _dispatchCreateOrder(String orderId, String tableId, double total) {
    context.read<OrderBloc>().add(OrderEvent.createOrderRequested(
      orderId: orderId,
      tableId: tableId,
      orderTotal: double.parse(total.toStringAsFixed(2)),
    ));
  }


  void _showClearCartDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.borderLg,
        ),
        title: Row(
          children: [
            Icon(
              HugeIcons.strokeRoundedAlert02,
              color: AppColors.warningOrange,
              size: 24.sp,
            ),
            SizedBox(width: AppSpacing.sm),
            const Text('Clear Cart'),
          ],
        ),
        content: const Text(
          'Are you sure you want to remove all items from your cart? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: Text(
              'Cancel',
              style: TextStyle(color: AppColors.mediumGray),
            ),
          ),
          SizedBox(
            width: 120.w,
            child: AppButton(
              label: 'Clear Cart',
              onPressed: () {
                MockCartDataSource.clearCart();
                _loadCartItems();
                context.pop();

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text('Cart cleared successfully'),
                    backgroundColor: AppColors.darkGray,
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                      borderRadius: AppRadius.borderMd,
                    ),
                  ),
                );
              },
              backgroundColor: AppColors.errorRed,
              textColor: AppColors.white,
            ),
          ),
        ],
      ),
    );
  }
}
