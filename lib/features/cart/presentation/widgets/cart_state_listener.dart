import 'package:flutter/material.dart';
import '../../infrastructure/datasources/mock_cart_data_source.dart';
import '../../domain/services/cart_service.dart';

/// Widget that listens to cart changes and rebuilds when cart is updated
class CartStateListener extends StatefulWidget {
  const CartStateListener({
    super.key,
    required this.builder,
  });

  final Widget Function(BuildContext context, int itemCount, double subtotal) builder;

  @override
  State<CartStateListener> createState() => _CartStateListenerState();
}

class _CartStateListenerState extends State<CartStateListener> {
  int _itemCount = 0;
  double _subtotal = 0.0;

  @override
  void initState() {
    super.initState();
    _updateCartState();
    // Listen to cart changes
    CartService.addListener(_updateCartState);
  }

  @override
  void dispose() {
    // Remove listener when widget is disposed
    CartService.removeListener(_updateCartState);
    super.dispose();
  }

  void _updateCartState() {
    setState(() {
      _itemCount = MockCartDataSource.getItemCount();
      _subtotal = MockCartDataSource.getSubtotal();
    });
  }

  @override
  Widget build(BuildContext context) {
    return widget.builder(context, _itemCount, _subtotal);
  }
}

/// Mixin to add cart state listening capabilities to any widget
mixin CartStateMixin<T extends StatefulWidget> on State<T> {
  int _cartItemCount = 0;
  double _cartSubtotal = 0.0;

  int get cartItemCount => _cartItemCount;
  double get cartSubtotal => _cartSubtotal;

  @override
  void initState() {
    super.initState();
    _updateCartState();
    // Listen to cart changes
    CartService.addListener(_updateCartState);
  }

  @override
  void dispose() {
    // Remove listener when widget is disposed
    CartService.removeListener(_updateCartState);
    super.dispose();
  }

  void _updateCartState() {
    setState(() {
      _cartItemCount = MockCartDataSource.getItemCount();
      _cartSubtotal = MockCartDataSource.getSubtotal();
    });
  }
}
