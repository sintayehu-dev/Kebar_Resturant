// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'table_api_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TableEntityImpl _$$TableEntityImplFromJson(Map<String, dynamic> json) =>
    _$TableEntityImpl(
      id: (json['id'] as num).toInt(),
      tableId: json['table_id'] as String,
      tableName: json['table_name'] as String?,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$TableEntityImplToJson(_$TableEntityImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'table_id': instance.tableId,
      'table_name': instance.tableName,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };

_$TablesPaginationImpl _$$TablesPaginationImplFromJson(
        Map<String, dynamic> json) =>
    _$TablesPaginationImpl(
      page: (json['page'] as num).toInt(),
      limit: (json['limit'] as num).toInt(),
      total: (json['total'] as num).toInt(),
      totalPages: (json['total_pages'] as num).toInt(),
      hasNext: json['has_next'] as bool,
      hasPrev: json['has_prev'] as bool,
      nextPage: (json['next_page'] as num?)?.toInt(),
      prevPage: (json['prev_page'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$TablesPaginationImplToJson(
        _$TablesPaginationImpl instance) =>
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

_$TablesResponseImpl _$$TablesResponseImplFromJson(Map<String, dynamic> json) =>
    _$TablesResponseImpl(
      data: (json['data'] as List<dynamic>)
          .map((e) => TableEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      pagination:
          TablesPagination.fromJson(json['pagination'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$TablesResponseImplToJson(
        _$TablesResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
      'pagination': instance.pagination,
    };
