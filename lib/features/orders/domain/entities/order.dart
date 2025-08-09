import 'package:equatable/equatable.dart';
import '../../../cart/domain/entities/cart_item.dart';

/// Order status enumeration
enum OrderStatus {
  pending,
  confirmed,
  preparing,
  ready,
  delivered,
  cancelled,
}

/// Extension to provide display properties for OrderStatus
extension OrderStatusExtension on OrderStatus {
  String get displayName {
    switch (this) {
      case OrderStatus.pending:
        return 'Pending';
      case OrderStatus.confirmed:
        return 'Confirmed';
      case OrderStatus.preparing:
        return 'Preparing';
      case OrderStatus.ready:
        return 'Ready';
      case OrderStatus.delivered:
        return 'Delivered';
      case OrderStatus.cancelled:
        return 'Cancelled';
    }
  }

  bool get canReorder {
    return this == OrderStatus.delivered || this == OrderStatus.cancelled;
  }

  bool get canCancel {
    return this == OrderStatus.pending || this == OrderStatus.confirmed;
  }
}

/// Order entity representing a customer order
class Order extends Equatable {
  const Order({
    required this.id,
    required this.orderNumber,
    required this.orderDate,
    required this.status,
    required this.items,
    required this.totalAmount,
    this.tableNumber,
    this.specialInstructions,
    this.estimatedDeliveryTime,
    this.actualDeliveryTime,
    this.paymentMethod,
    this.restaurantName = 'Kebar Restaurant',
    this.restaurantAddress = '123 Main Street, City',
    this.restaurantPhone = '+1 (555) 123-4567',
  });

  final String id;
  final String orderNumber;
  final DateTime orderDate;
  final OrderStatus status;
  final List<CartItem> items;
  final double totalAmount;
  final int? tableNumber;
  final String? specialInstructions;
  final DateTime? estimatedDeliveryTime;
  final DateTime? actualDeliveryTime;
  final String? paymentMethod;
  final String restaurantName;
  final String restaurantAddress;
  final String restaurantPhone;

  /// Calculate subtotal (before tax and fees)
  double get subtotal => items.fold(0.0, (sum, item) => sum + item.totalPrice);

  /// Calculate tax amount (assuming 10% tax rate)
  double get taxAmount => subtotal * 0.10;

  /// Get total number of items in the order
  int get itemCount => items.fold(0, (sum, item) => sum + item.quantity);

  /// Check if order is active (not delivered or cancelled)
  bool get isActive =>
      status != OrderStatus.delivered && status != OrderStatus.cancelled;

  @override
  List<Object?> get props => [
        id,
        orderNumber,
        orderDate,
        status,
        items,
        totalAmount,
        tableNumber,
        specialInstructions,
        estimatedDeliveryTime,
        actualDeliveryTime,
        paymentMethod,
        restaurantName,
        restaurantAddress,
        restaurantPhone,
      ];

  Order copyWith({
    String? id,
    String? orderNumber,
    DateTime? orderDate,
    OrderStatus? status,
    List<CartItem>? items,
    double? totalAmount,
    int? tableNumber,
    String? specialInstructions,
    DateTime? estimatedDeliveryTime,
    DateTime? actualDeliveryTime,
    String? paymentMethod,
    String? restaurantName,
    String? restaurantAddress,
    String? restaurantPhone,
  }) {
    return Order(
      id: id ?? this.id,
      orderNumber: orderNumber ?? this.orderNumber,
      orderDate: orderDate ?? this.orderDate,
      status: status ?? this.status,
      items: items ?? this.items,
      totalAmount: totalAmount ?? this.totalAmount,
      tableNumber: tableNumber ?? this.tableNumber,
      specialInstructions: specialInstructions ?? this.specialInstructions,
      estimatedDeliveryTime:
          estimatedDeliveryTime ?? this.estimatedDeliveryTime,
      actualDeliveryTime: actualDeliveryTime ?? this.actualDeliveryTime,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      restaurantName: restaurantName ?? this.restaurantName,
      restaurantAddress: restaurantAddress ?? this.restaurantAddress,
      restaurantPhone: restaurantPhone ?? this.restaurantPhone,
    );
  }
}
