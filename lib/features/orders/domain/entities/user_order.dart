part of 'order.dart';

/// User order entity representing an order in the user's order history
@freezed
class UserOrder with _$UserOrder {
  const factory UserOrder({
    required int id,
    @JsonKey(name: 'order_id') required String orderId,
    @JsonKey(name: 'order_date') DateTime? orderDate,
    @JsonKey(name: 'order_status') String? orderStatus,
    @JsonKey(name: 'order_total') required double orderTotal,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
    @JsonKey(name: 'order_items') List<ApiOrderItem>? orderItems,
    @JsonKey(name: 'user_id') String? userId,
    @JsonKey(name: 'table_id') String? tableId,
  }) = _UserOrder;

  factory UserOrder.fromJson(Map<String, dynamic> json) => _$UserOrderFromJson(json);
}

/// Pagination info for user orders endpoint
@freezed
class UserOrdersPagination with _$UserOrdersPagination {
  const factory UserOrdersPagination({
    required int page,
    required int limit,
    required int total,
    @JsonKey(name: 'total_pages') required int totalPages,
    @JsonKey(name: 'has_next') required bool hasNext,
    @JsonKey(name: 'has_prev') required bool hasPrev,
    @JsonKey(name: 'next_page') int? nextPage,
    @JsonKey(name: 'prev_page') int? prevPage,
  }) = _UserOrdersPagination;

  factory UserOrdersPagination.fromJson(Map<String, dynamic> json) => _$UserOrdersPaginationFromJson(json);
}

/// User orders response containing list of orders with pagination
@freezed
class UserOrdersResponse with _$UserOrdersResponse {
  const factory UserOrdersResponse({
    required List<UserOrder> data,
    required UserOrdersPagination pagination,
  }) = _UserOrdersResponse;

  const UserOrdersResponse._();

  factory UserOrdersResponse.fromJson(Map<String, dynamic> json) => _$UserOrdersResponseFromJson(json);

  List<UserOrder> get orders => data;
}

/// UI-friendly user order entity (like `Order` in order.dart)
class UserOrderSummary extends Equatable {
  const UserOrderSummary({
    required this.id,
    required this.orderId,
    required this.orderDate,
    required this.status,
    required this.orderTotal,
    this.tableId,
  });

  final int id;
  final String orderId;
  final DateTime? orderDate;
  final OrderStatus status;
  final double orderTotal;
  final String? tableId;

  bool get isActive => status != OrderStatus.delivered && status != OrderStatus.cancelled;

  @override
  List<Object?> get props => [id, orderId, orderDate, status, orderTotal, tableId];

  UserOrderSummary copyWith({
    int? id,
    String? orderId,
    DateTime? orderDate,
    OrderStatus? status,
    double? orderTotal,
    String? tableId,
  }) {
    return UserOrderSummary(
      id: id ?? this.id,
      orderId: orderId ?? this.orderId,
      orderDate: orderDate ?? this.orderDate,
      status: status ?? this.status,
      orderTotal: orderTotal ?? this.orderTotal,
      tableId: tableId ?? this.tableId,
    );
  }
}

OrderStatus _parseOrderStatus(String? status) {
  switch ((status ?? '').toLowerCase()) {
    case 'pending':
      return OrderStatus.pending;
    case 'confirmed':
      return OrderStatus.confirmed;
    case 'preparing':
      return OrderStatus.preparing;
    case 'ready':
      return OrderStatus.ready;
    case 'delivered':
    case 'completed':  // Backend uses 'completed' instead of 'delivered'
      return OrderStatus.delivered;
    case 'invoiced':   // Backend has 'invoiced' status - treat as delivered
      return OrderStatus.delivered;
    case 'cancelled':
    case 'canceled':
      return OrderStatus.cancelled;
    default:
      return OrderStatus.pending;
  }
}

extension UserOrderToSummary on UserOrder {
  UserOrderSummary toSummary() {
    return UserOrderSummary(
      id: id,
      orderId: orderId,
      orderDate: orderDate,
      status: _parseOrderStatus(orderStatus),
      orderTotal: orderTotal,
      tableId: tableId,
    );
  }
}

/// UI-friendly order detail entity for detail screen consumption
class OrderDetail extends Equatable {
  const OrderDetail({
    required this.id,
    required this.orderId,
    required this.orderDate,
    required this.status,
    required this.orderTotal,
    required this.items,
    this.userId,
    this.tableId,
  });

  final int id;
  final String orderId;
  final DateTime? orderDate;
  final OrderStatus status;
  final double orderTotal;
  final List<ApiOrderItem> items;
  final String? userId;
  final String? tableId;

  @override
  List<Object?> get props => [id, orderId, orderDate, status, orderTotal, items, userId, tableId];
}

extension UserOrderToDetail on UserOrder {
  OrderDetail toDetail() {
    return OrderDetail(
      id: id,
      orderId: orderId,
      orderDate: orderDate,
      status: _parseOrderStatus(orderStatus),
      orderTotal: orderTotal,
      items: (orderItems ?? const <ApiOrderItem>[]),
      userId: userId,
      tableId: tableId,
    );
  }
}
