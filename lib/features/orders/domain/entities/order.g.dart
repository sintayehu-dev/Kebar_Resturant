// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ApiOrderImpl _$$ApiOrderImplFromJson(Map<String, dynamic> json) =>
    _$ApiOrderImpl(
      id: (json['id'] as num).toInt(),
      orderId: json['order_id'] as String,
      orderDate: json['order_date'] == null
          ? null
          : DateTime.parse(json['order_date'] as String),
      orderStatus: json['order_status'] as String?,
      orderTotal: (json['order_total'] as num).toDouble(),
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
      userId: json['user_id'] as String?,
      tableId: json['table_id'] as String?,
      orderItems: (json['order_items'] as List<dynamic>?)
          ?.map((e) => ApiOrderItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$ApiOrderImplToJson(_$ApiOrderImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'order_id': instance.orderId,
      'order_date': instance.orderDate?.toIso8601String(),
      'order_status': instance.orderStatus,
      'order_total': instance.orderTotal,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
      'user_id': instance.userId,
      'table_id': instance.tableId,
      'order_items': instance.orderItems,
    };

_$ApiOrderItemImpl _$$ApiOrderItemImplFromJson(Map<String, dynamic> json) =>
    _$ApiOrderItemImpl(
      id: (json['id'] as num).toInt(),
      orderItemId: json['order_item_id'] as String?,
      orderId: json['order_id'] as String,
      foodId: json['food_id'] as String,
      quantity: (json['quantity'] as num).toInt(),
      customizations: (json['customizations'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      specialInstructions: json['special_instructions'] as String?,
      unitPrice: (json['unit_price'] as num?)?.toDouble(),
      totalPrice: (json['total_price'] as num?)?.toDouble(),
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$ApiOrderItemImplToJson(_$ApiOrderItemImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'order_item_id': instance.orderItemId,
      'order_id': instance.orderId,
      'food_id': instance.foodId,
      'quantity': instance.quantity,
      'customizations': instance.customizations,
      'special_instructions': instance.specialInstructions,
      'unit_price': instance.unitPrice,
      'total_price': instance.totalPrice,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };

_$ApiOrdersPaginationImpl _$$ApiOrdersPaginationImplFromJson(
        Map<String, dynamic> json) =>
    _$ApiOrdersPaginationImpl(
      page: (json['page'] as num).toInt(),
      limit: (json['limit'] as num).toInt(),
      total: (json['total'] as num).toInt(),
      totalPages: (json['total_pages'] as num).toInt(),
      hasNext: json['has_next'] as bool,
      hasPrev: json['has_prev'] as bool,
      nextPage: (json['next_page'] as num?)?.toInt(),
      prevPage: (json['prev_page'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$ApiOrdersPaginationImplToJson(
        _$ApiOrdersPaginationImpl instance) =>
    <String, dynamic>{
      'page': instance.page,
      'limit': instance.limit,
      'total': instance.total,
      'total_pages': instance.totalPages,
      'has_next': instance.hasNext,
      'has_prev': instance.hasPrev,
      'next_page': instance.nextPage,
      'prev_page': instance.prevPage,
    };

_$ApiOrdersResponseImpl _$$ApiOrdersResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$ApiOrdersResponseImpl(
      data: (json['data'] as List<dynamic>)
          .map((e) => ApiOrder.fromJson(e as Map<String, dynamic>))
          .toList(),
      pagination: ApiOrdersPagination.fromJson(
          json['pagination'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$ApiOrdersResponseImplToJson(
        _$ApiOrdersResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
      'pagination': instance.pagination,
    };

_$UserOrderImpl _$$UserOrderImplFromJson(Map<String, dynamic> json) =>
    _$UserOrderImpl(
      id: (json['id'] as num).toInt(),
      orderId: json['order_id'] as String,
      orderDate: json['order_date'] == null
          ? null
          : DateTime.parse(json['order_date'] as String),
      orderStatus: json['order_status'] as String?,
      orderTotal: (json['order_total'] as num).toDouble(),
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
      orderItems: (json['order_items'] as List<dynamic>?)
          ?.map((e) => ApiOrderItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      userId: json['user_id'] as String?,
      tableId: json['table_id'] as String?,
    );

Map<String, dynamic> _$$UserOrderImplToJson(_$UserOrderImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'order_id': instance.orderId,
      'order_date': instance.orderDate?.toIso8601String(),
      'order_status': instance.orderStatus,
      'order_total': instance.orderTotal,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
      'order_items': instance.orderItems,
      'user_id': instance.userId,
      'table_id': instance.tableId,
    };

_$UserOrdersPaginationImpl _$$UserOrdersPaginationImplFromJson(
        Map<String, dynamic> json) =>
    _$UserOrdersPaginationImpl(
      page: (json['page'] as num).toInt(),
      limit: (json['limit'] as num).toInt(),
      total: (json['total'] as num).toInt(),
      totalPages: (json['total_pages'] as num).toInt(),
      hasNext: json['has_next'] as bool,
      hasPrev: json['has_prev'] as bool,
      nextPage: (json['next_page'] as num?)?.toInt(),
      prevPage: (json['prev_page'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$UserOrdersPaginationImplToJson(
        _$UserOrdersPaginationImpl instance) =>
    <String, dynamic>{
      'page': instance.page,
      'limit': instance.limit,
      'total': instance.total,
      'total_pages': instance.totalPages,
      'has_next': instance.hasNext,
      'has_prev': instance.hasPrev,
      'next_page': instance.nextPage,
      'prev_page': instance.prevPage,
    };

_$UserOrdersResponseImpl _$$UserOrdersResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$UserOrdersResponseImpl(
      data: (json['data'] as List<dynamic>)
          .map((e) => UserOrder.fromJson(e as Map<String, dynamic>))
          .toList(),
      pagination: UserOrdersPagination.fromJson(
          json['pagination'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$UserOrdersResponseImplToJson(
        _$UserOrdersResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
      'pagination': instance.pagination,
    };
