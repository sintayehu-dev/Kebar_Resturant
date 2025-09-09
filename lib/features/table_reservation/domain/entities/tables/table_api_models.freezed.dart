// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'table_api_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TableEntity _$TableEntityFromJson(Map<String, dynamic> json) {
  return _TableEntity.fromJson(json);
}

/// @nodoc
mixin _$TableEntity {
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'table_id')
  String get tableId => throw _privateConstructorUsedError;
  @JsonKey(name: 'table_name')
  String? get tableName => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this TableEntity to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TableEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TableEntityCopyWith<TableEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TableEntityCopyWith<$Res> {
  factory $TableEntityCopyWith(
          TableEntity value, $Res Function(TableEntity) then) =
      _$TableEntityCopyWithImpl<$Res, TableEntity>;
  @useResult
  $Res call(
      {int id,
      @JsonKey(name: 'table_id') String tableId,
      @JsonKey(name: 'table_name') String? tableName,
      @JsonKey(name: 'created_at') DateTime? createdAt,
      @JsonKey(name: 'updated_at') DateTime? updatedAt});
}

/// @nodoc
class _$TableEntityCopyWithImpl<$Res, $Val extends TableEntity>
    implements $TableEntityCopyWith<$Res> {
  _$TableEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TableEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? tableId = null,
    Object? tableName = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      tableId: null == tableId
          ? _value.tableId
          : tableId // ignore: cast_nullable_to_non_nullable
              as String,
      tableName: freezed == tableName
          ? _value.tableName
          : tableName // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TableEntityImplCopyWith<$Res>
    implements $TableEntityCopyWith<$Res> {
  factory _$$TableEntityImplCopyWith(
          _$TableEntityImpl value, $Res Function(_$TableEntityImpl) then) =
      __$$TableEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      @JsonKey(name: 'table_id') String tableId,
      @JsonKey(name: 'table_name') String? tableName,
      @JsonKey(name: 'created_at') DateTime? createdAt,
      @JsonKey(name: 'updated_at') DateTime? updatedAt});
}

/// @nodoc
class __$$TableEntityImplCopyWithImpl<$Res>
    extends _$TableEntityCopyWithImpl<$Res, _$TableEntityImpl>
    implements _$$TableEntityImplCopyWith<$Res> {
  __$$TableEntityImplCopyWithImpl(
      _$TableEntityImpl _value, $Res Function(_$TableEntityImpl) _then)
      : super(_value, _then);

  /// Create a copy of TableEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? tableId = null,
    Object? tableName = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$TableEntityImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      tableId: null == tableId
          ? _value.tableId
          : tableId // ignore: cast_nullable_to_non_nullable
              as String,
      tableName: freezed == tableName
          ? _value.tableName
          : tableName // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TableEntityImpl extends _TableEntity {
  const _$TableEntityImpl(
      {required this.id,
      @JsonKey(name: 'table_id') required this.tableId,
      @JsonKey(name: 'table_name') this.tableName,
      @JsonKey(name: 'created_at') this.createdAt,
      @JsonKey(name: 'updated_at') this.updatedAt})
      : super._();

  factory _$TableEntityImpl.fromJson(Map<String, dynamic> json) =>
      _$$TableEntityImplFromJson(json);

  @override
  final int id;
  @override
  @JsonKey(name: 'table_id')
  final String tableId;
  @override
  @JsonKey(name: 'table_name')
  final String? tableName;
  @override
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'TableEntity(id: $id, tableId: $tableId, tableName: $tableName, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TableEntityImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.tableId, tableId) || other.tableId == tableId) &&
            (identical(other.tableName, tableName) ||
                other.tableName == tableName) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, tableId, tableName, createdAt, updatedAt);

  /// Create a copy of TableEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TableEntityImplCopyWith<_$TableEntityImpl> get copyWith =>
      __$$TableEntityImplCopyWithImpl<_$TableEntityImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TableEntityImplToJson(
      this,
    );
  }
}

abstract class _TableEntity extends TableEntity {
  const factory _TableEntity(
          {required final int id,
          @JsonKey(name: 'table_id') required final String tableId,
          @JsonKey(name: 'table_name') final String? tableName,
          @JsonKey(name: 'created_at') final DateTime? createdAt,
          @JsonKey(name: 'updated_at') final DateTime? updatedAt}) =
      _$TableEntityImpl;
  const _TableEntity._() : super._();

  factory _TableEntity.fromJson(Map<String, dynamic> json) =
      _$TableEntityImpl.fromJson;

  @override
  int get id;
  @override
  @JsonKey(name: 'table_id')
  String get tableId;
  @override
  @JsonKey(name: 'table_name')
  String? get tableName;
  @override
  @JsonKey(name: 'created_at')
  DateTime? get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt;

  /// Create a copy of TableEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TableEntityImplCopyWith<_$TableEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TablesPagination _$TablesPaginationFromJson(Map<String, dynamic> json) {
  return _TablesPagination.fromJson(json);
}

/// @nodoc
mixin _$TablesPagination {
  int get page => throw _privateConstructorUsedError;
  int get limit => throw _privateConstructorUsedError;
  int get total => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_pages')
  int get totalPages => throw _privateConstructorUsedError;
  @JsonKey(name: 'has_next')
  bool get hasNext => throw _privateConstructorUsedError;
  @JsonKey(name: 'has_prev')
  bool get hasPrev => throw _privateConstructorUsedError;
  @JsonKey(name: 'next_page')
  int? get nextPage => throw _privateConstructorUsedError;
  @JsonKey(name: 'prev_page')
  int? get prevPage => throw _privateConstructorUsedError;

  /// Serializes this TablesPagination to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TablesPagination
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TablesPaginationCopyWith<TablesPagination> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TablesPaginationCopyWith<$Res> {
  factory $TablesPaginationCopyWith(
          TablesPagination value, $Res Function(TablesPagination) then) =
      _$TablesPaginationCopyWithImpl<$Res, TablesPagination>;
  @useResult
  $Res call(
      {int page,
      int limit,
      int total,
      @JsonKey(name: 'total_pages') int totalPages,
      @JsonKey(name: 'has_next') bool hasNext,
      @JsonKey(name: 'has_prev') bool hasPrev,
      @JsonKey(name: 'next_page') int? nextPage,
      @JsonKey(name: 'prev_page') int? prevPage});
}

/// @nodoc
class _$TablesPaginationCopyWithImpl<$Res, $Val extends TablesPagination>
    implements $TablesPaginationCopyWith<$Res> {
  _$TablesPaginationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TablesPagination
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? page = null,
    Object? limit = null,
    Object? total = null,
    Object? totalPages = null,
    Object? hasNext = null,
    Object? hasPrev = null,
    Object? nextPage = freezed,
    Object? prevPage = freezed,
  }) {
    return _then(_value.copyWith(
      page: null == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as int,
      limit: null == limit
          ? _value.limit
          : limit // ignore: cast_nullable_to_non_nullable
              as int,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
      totalPages: null == totalPages
          ? _value.totalPages
          : totalPages // ignore: cast_nullable_to_non_nullable
              as int,
      hasNext: null == hasNext
          ? _value.hasNext
          : hasNext // ignore: cast_nullable_to_non_nullable
              as bool,
      hasPrev: null == hasPrev
          ? _value.hasPrev
          : hasPrev // ignore: cast_nullable_to_non_nullable
              as bool,
      nextPage: freezed == nextPage
          ? _value.nextPage
          : nextPage // ignore: cast_nullable_to_non_nullable
              as int?,
      prevPage: freezed == prevPage
          ? _value.prevPage
          : prevPage // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TablesPaginationImplCopyWith<$Res>
    implements $TablesPaginationCopyWith<$Res> {
  factory _$$TablesPaginationImplCopyWith(_$TablesPaginationImpl value,
          $Res Function(_$TablesPaginationImpl) then) =
      __$$TablesPaginationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int page,
      int limit,
      int total,
      @JsonKey(name: 'total_pages') int totalPages,
      @JsonKey(name: 'has_next') bool hasNext,
      @JsonKey(name: 'has_prev') bool hasPrev,
      @JsonKey(name: 'next_page') int? nextPage,
      @JsonKey(name: 'prev_page') int? prevPage});
}

/// @nodoc
class __$$TablesPaginationImplCopyWithImpl<$Res>
    extends _$TablesPaginationCopyWithImpl<$Res, _$TablesPaginationImpl>
    implements _$$TablesPaginationImplCopyWith<$Res> {
  __$$TablesPaginationImplCopyWithImpl(_$TablesPaginationImpl _value,
      $Res Function(_$TablesPaginationImpl) _then)
      : super(_value, _then);

  /// Create a copy of TablesPagination
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? page = null,
    Object? limit = null,
    Object? total = null,
    Object? totalPages = null,
    Object? hasNext = null,
    Object? hasPrev = null,
    Object? nextPage = freezed,
    Object? prevPage = freezed,
  }) {
    return _then(_$TablesPaginationImpl(
      page: null == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as int,
      limit: null == limit
          ? _value.limit
          : limit // ignore: cast_nullable_to_non_nullable
              as int,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
      totalPages: null == totalPages
          ? _value.totalPages
          : totalPages // ignore: cast_nullable_to_non_nullable
              as int,
      hasNext: null == hasNext
          ? _value.hasNext
          : hasNext // ignore: cast_nullable_to_non_nullable
              as bool,
      hasPrev: null == hasPrev
          ? _value.hasPrev
          : hasPrev // ignore: cast_nullable_to_non_nullable
              as bool,
      nextPage: freezed == nextPage
          ? _value.nextPage
          : nextPage // ignore: cast_nullable_to_non_nullable
              as int?,
      prevPage: freezed == prevPage
          ? _value.prevPage
          : prevPage // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TablesPaginationImpl extends _TablesPagination {
  const _$TablesPaginationImpl(
      {required this.page,
      required this.limit,
      required this.total,
      @JsonKey(name: 'total_pages') required this.totalPages,
      @JsonKey(name: 'has_next') required this.hasNext,
      @JsonKey(name: 'has_prev') required this.hasPrev,
      @JsonKey(name: 'next_page') this.nextPage,
      @JsonKey(name: 'prev_page') this.prevPage})
      : super._();

  factory _$TablesPaginationImpl.fromJson(Map<String, dynamic> json) =>
      _$$TablesPaginationImplFromJson(json);

  @override
  final int page;
  @override
  final int limit;
  @override
  final int total;
  @override
  @JsonKey(name: 'total_pages')
  final int totalPages;
  @override
  @JsonKey(name: 'has_next')
  final bool hasNext;
  @override
  @JsonKey(name: 'has_prev')
  final bool hasPrev;
  @override
  @JsonKey(name: 'next_page')
  final int? nextPage;
  @override
  @JsonKey(name: 'prev_page')
  final int? prevPage;

  @override
  String toString() {
    return 'TablesPagination(page: $page, limit: $limit, total: $total, totalPages: $totalPages, hasNext: $hasNext, hasPrev: $hasPrev, nextPage: $nextPage, prevPage: $prevPage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TablesPaginationImpl &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.totalPages, totalPages) ||
                other.totalPages == totalPages) &&
            (identical(other.hasNext, hasNext) || other.hasNext == hasNext) &&
            (identical(other.hasPrev, hasPrev) || other.hasPrev == hasPrev) &&
            (identical(other.nextPage, nextPage) ||
                other.nextPage == nextPage) &&
            (identical(other.prevPage, prevPage) ||
                other.prevPage == prevPage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, page, limit, total, totalPages,
      hasNext, hasPrev, nextPage, prevPage);

  /// Create a copy of TablesPagination
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TablesPaginationImplCopyWith<_$TablesPaginationImpl> get copyWith =>
      __$$TablesPaginationImplCopyWithImpl<_$TablesPaginationImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TablesPaginationImplToJson(
      this,
    );
  }
}

abstract class _TablesPagination extends TablesPagination {
  const factory _TablesPagination(
          {required final int page,
          required final int limit,
          required final int total,
          @JsonKey(name: 'total_pages') required final int totalPages,
          @JsonKey(name: 'has_next') required final bool hasNext,
          @JsonKey(name: 'has_prev') required final bool hasPrev,
          @JsonKey(name: 'next_page') final int? nextPage,
          @JsonKey(name: 'prev_page') final int? prevPage}) =
      _$TablesPaginationImpl;
  const _TablesPagination._() : super._();

  factory _TablesPagination.fromJson(Map<String, dynamic> json) =
      _$TablesPaginationImpl.fromJson;

  @override
  int get page;
  @override
  int get limit;
  @override
  int get total;
  @override
  @JsonKey(name: 'total_pages')
  int get totalPages;
  @override
  @JsonKey(name: 'has_next')
  bool get hasNext;
  @override
  @JsonKey(name: 'has_prev')
  bool get hasPrev;
  @override
  @JsonKey(name: 'next_page')
  int? get nextPage;
  @override
  @JsonKey(name: 'prev_page')
  int? get prevPage;

  /// Create a copy of TablesPagination
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TablesPaginationImplCopyWith<_$TablesPaginationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TablesResponse _$TablesResponseFromJson(Map<String, dynamic> json) {
  return _TablesResponse.fromJson(json);
}

/// @nodoc
mixin _$TablesResponse {
  List<TableEntity> get data => throw _privateConstructorUsedError;
  TablesPagination get pagination => throw _privateConstructorUsedError;

  /// Serializes this TablesResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TablesResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TablesResponseCopyWith<TablesResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TablesResponseCopyWith<$Res> {
  factory $TablesResponseCopyWith(
          TablesResponse value, $Res Function(TablesResponse) then) =
      _$TablesResponseCopyWithImpl<$Res, TablesResponse>;
  @useResult
  $Res call({List<TableEntity> data, TablesPagination pagination});

  $TablesPaginationCopyWith<$Res> get pagination;
}

/// @nodoc
class _$TablesResponseCopyWithImpl<$Res, $Val extends TablesResponse>
    implements $TablesResponseCopyWith<$Res> {
  _$TablesResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TablesResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? pagination = null,
  }) {
    return _then(_value.copyWith(
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as List<TableEntity>,
      pagination: null == pagination
          ? _value.pagination
          : pagination // ignore: cast_nullable_to_non_nullable
              as TablesPagination,
    ) as $Val);
  }

  /// Create a copy of TablesResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TablesPaginationCopyWith<$Res> get pagination {
    return $TablesPaginationCopyWith<$Res>(_value.pagination, (value) {
      return _then(_value.copyWith(pagination: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$TablesResponseImplCopyWith<$Res>
    implements $TablesResponseCopyWith<$Res> {
  factory _$$TablesResponseImplCopyWith(_$TablesResponseImpl value,
          $Res Function(_$TablesResponseImpl) then) =
      __$$TablesResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<TableEntity> data, TablesPagination pagination});

  @override
  $TablesPaginationCopyWith<$Res> get pagination;
}

/// @nodoc
class __$$TablesResponseImplCopyWithImpl<$Res>
    extends _$TablesResponseCopyWithImpl<$Res, _$TablesResponseImpl>
    implements _$$TablesResponseImplCopyWith<$Res> {
  __$$TablesResponseImplCopyWithImpl(
      _$TablesResponseImpl _value, $Res Function(_$TablesResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of TablesResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? pagination = null,
  }) {
    return _then(_$TablesResponseImpl(
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<TableEntity>,
      pagination: null == pagination
          ? _value.pagination
          : pagination // ignore: cast_nullable_to_non_nullable
              as TablesPagination,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TablesResponseImpl extends _TablesResponse {
  const _$TablesResponseImpl(
      {required final List<TableEntity> data, required this.pagination})
      : _data = data,
        super._();

  factory _$TablesResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$TablesResponseImplFromJson(json);

  final List<TableEntity> _data;
  @override
  List<TableEntity> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  final TablesPagination pagination;

  @override
  String toString() {
    return 'TablesResponse(data: $data, pagination: $pagination)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TablesResponseImpl &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            (identical(other.pagination, pagination) ||
                other.pagination == pagination));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_data), pagination);

  /// Create a copy of TablesResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TablesResponseImplCopyWith<_$TablesResponseImpl> get copyWith =>
      __$$TablesResponseImplCopyWithImpl<_$TablesResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TablesResponseImplToJson(
      this,
    );
  }
}

abstract class _TablesResponse extends TablesResponse {
  const factory _TablesResponse(
      {required final List<TableEntity> data,
      required final TablesPagination pagination}) = _$TablesResponseImpl;
  const _TablesResponse._() : super._();

  factory _TablesResponse.fromJson(Map<String, dynamic> json) =
      _$TablesResponseImpl.fromJson;

  @override
  List<TableEntity> get data;
  @override
  TablesPagination get pagination;

  /// Create a copy of TablesResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TablesResponseImplCopyWith<_$TablesResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
