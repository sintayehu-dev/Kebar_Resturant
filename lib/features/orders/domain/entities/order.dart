import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:equatable/equatable.dart';
import '../../../cart/domain/entities/cart_item.dart';

part 'order.freezed.dart';
part 'order.g.dart';
part 'user_order.dart';

@freezed
class ApiOrder with _$ApiOrder {
  const factory ApiOrder({
    required int id,
    @JsonKey(name: 'order_id') required String orderId,
    @JsonKey(name: 'order_date') DateTime? orderDate,
    @JsonKey(name: 'order_status') String? orderStatus,
    @JsonKey(name: 'order_total') required double orderTotal,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
    @JsonKey(name: 'user_id') String? userId,
    @JsonKey(name: 'table_id') String? tableId,
    // Optional inline items if backend embeds them
    @JsonKey(name: 'order_items') List<ApiOrderItem>? orderItems,
  }) = _ApiOrder;

  const ApiOrder._();

  factory ApiOrder.fromJson(Map<String, dynamic> json) => _$ApiOrderFromJson(json);
}

@freezed
class ApiOrderItem with _$ApiOrderItem {
  const factory ApiOrderItem({
    required int id,
    @JsonKey(name: 'order_item_id') String? orderItemId,
    @JsonKey(name: 'order_id') required String orderId,
    @JsonKey(name: 'food_id') required String foodId,
    required int quantity,
    @Default(<String>[]) List<String> customizations,
    @JsonKey(name: 'special_instructions') String? specialInstructions,
    @JsonKey(name: 'unit_price') double? unitPrice,
    @JsonKey(name: 'total_price') double? totalPrice,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  }) = _ApiOrderItem;

  const ApiOrderItem._();

  factory ApiOrderItem.fromJson(Map<String, dynamic> json) => _$ApiOrderItemFromJson(json);
}

@freezed
class ApiOrdersPagination with _$ApiOrdersPagination {
  const factory ApiOrdersPagination({
    required int page,
    required int limit,
    required int total,
    @JsonKey(name: 'total_pages') required int totalPages,
    @JsonKey(name: 'has_next') required bool hasNext,
    @JsonKey(name: 'has_prev') required bool hasPrev,
    @JsonKey(name: 'next_page') int? nextPage,
    @JsonKey(name: 'prev_page') int? prevPage,
  }) = _ApiOrdersPagination;

  const ApiOrdersPagination._();

  factory ApiOrdersPagination.fromJson(Map<String, dynamic> json) => _$ApiOrdersPaginationFromJson(json);
}

@freezed
class ApiOrdersResponse with _$ApiOrdersResponse {
  const factory ApiOrdersResponse({
    required List<ApiOrder> data,
    required ApiOrdersPagination pagination,
  }) = _ApiOrdersResponse;

  const ApiOrdersResponse._();

  factory ApiOrdersResponse.fromJson(Map<String, dynamic> json) => _$ApiOrdersResponseFromJson(json);

  List<ApiOrder> get orders => data;
}

// Legacy and flexible support
class LegacyApiOrdersResponse {
  const LegacyApiOrdersResponse({required this.orders});

  final List<ApiOrder> orders;

  factory LegacyApiOrdersResponse.fromJson(Map<String, dynamic> json) {
    if (json.containsKey('data') && json['data'] is List) {
      final list = json['data'] as List;
      final items = list.map((e) => ApiOrder.fromJson(e as Map<String, dynamic>)).toList();
      return LegacyApiOrdersResponse(orders: items);
    }
    if (json.containsKey('orders') && json['orders'] is List) {
      final list = json['orders'] as List;
      final items = list.map((e) => ApiOrder.fromJson(e as Map<String, dynamic>)).toList();
      return LegacyApiOrdersResponse(orders: items);
    }
    return const LegacyApiOrdersResponse(orders: []);
  }

  factory LegacyApiOrdersResponse.fromList(List<dynamic> list) {
    final items = list.map((e) => ApiOrder.fromJson(e as Map<String, dynamic>)).toList();
    return LegacyApiOrdersResponse(orders: items);
  }
}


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
