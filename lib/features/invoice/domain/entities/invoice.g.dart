// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invoice.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ApiInvoiceImpl _$$ApiInvoiceImplFromJson(Map<String, dynamic> json) =>
    _$ApiInvoiceImpl(
      id: (json['id'] as num).toInt(),
      invoiceId: json['invoice_id'] as String,
      orderId: json['order_id'] as String,
      paymentStatus: json['payment_status'] as String,
      paymentMethod: json['payment_method'] as String,
      paymentDueDate: DateTime.parse(json['payment_due_date'] as String),
      totalAmount: (json['total_amount'] as num).toDouble(),
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$ApiInvoiceImplToJson(_$ApiInvoiceImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'invoice_id': instance.invoiceId,
      'order_id': instance.orderId,
      'payment_status': instance.paymentStatus,
      'payment_method': instance.paymentMethod,
      'payment_due_date': instance.paymentDueDate.toIso8601String(),
      'total_amount': instance.totalAmount,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };

_$ApiInvoicesPaginationImpl _$$ApiInvoicesPaginationImplFromJson(
        Map<String, dynamic> json) =>
    _$ApiInvoicesPaginationImpl(
      page: (json['page'] as num).toInt(),
      limit: (json['limit'] as num).toInt(),
      total: (json['total'] as num).toInt(),
      totalPages: (json['total_pages'] as num).toInt(),
      hasNext: json['has_next'] as bool,
      hasPrev: json['has_prev'] as bool,
      nextPage: (json['next_page'] as num?)?.toInt(),
      prevPage: (json['prev_page'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$ApiInvoicesPaginationImplToJson(
        _$ApiInvoicesPaginationImpl instance) =>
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

_$ApiInvoicesResponseImpl _$$ApiInvoicesResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$ApiInvoicesResponseImpl(
      data: (json['data'] as List<dynamic>)
          .map((e) => ApiInvoice.fromJson(e as Map<String, dynamic>))
          .toList(),
      pagination: ApiInvoicesPagination.fromJson(
          json['pagination'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$ApiInvoicesResponseImplToJson(
        _$ApiInvoicesResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
      'pagination': instance.pagination,
    };
