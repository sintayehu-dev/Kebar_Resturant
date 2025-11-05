// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'invoice.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ApiInvoice _$ApiInvoiceFromJson(Map<String, dynamic> json) {
  return _ApiInvoice.fromJson(json);
}

/// @nodoc
mixin _$ApiInvoice {
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'invoice_id')
  String get invoiceId => throw _privateConstructorUsedError;
  @JsonKey(name: 'order_id')
  String get orderId => throw _privateConstructorUsedError;
  @JsonKey(name: 'payment_status')
  String get paymentStatus => throw _privateConstructorUsedError;
  @JsonKey(name: 'payment_method')
  String get paymentMethod => throw _privateConstructorUsedError;
  @JsonKey(name: 'payment_due_date')
  DateTime get paymentDueDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_amount')
  double get totalAmount => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this ApiInvoice to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ApiInvoice
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ApiInvoiceCopyWith<ApiInvoice> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ApiInvoiceCopyWith<$Res> {
  factory $ApiInvoiceCopyWith(
          ApiInvoice value, $Res Function(ApiInvoice) then) =
      _$ApiInvoiceCopyWithImpl<$Res, ApiInvoice>;
  @useResult
  $Res call(
      {int id,
      @JsonKey(name: 'invoice_id') String invoiceId,
      @JsonKey(name: 'order_id') String orderId,
      @JsonKey(name: 'payment_status') String paymentStatus,
      @JsonKey(name: 'payment_method') String paymentMethod,
      @JsonKey(name: 'payment_due_date') DateTime paymentDueDate,
      @JsonKey(name: 'total_amount') double totalAmount,
      @JsonKey(name: 'created_at') DateTime? createdAt,
      @JsonKey(name: 'updated_at') DateTime? updatedAt});
}

/// @nodoc
class _$ApiInvoiceCopyWithImpl<$Res, $Val extends ApiInvoice>
    implements $ApiInvoiceCopyWith<$Res> {
  _$ApiInvoiceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ApiInvoice
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? invoiceId = null,
    Object? orderId = null,
    Object? paymentStatus = null,
    Object? paymentMethod = null,
    Object? paymentDueDate = null,
    Object? totalAmount = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      invoiceId: null == invoiceId
          ? _value.invoiceId
          : invoiceId // ignore: cast_nullable_to_non_nullable
              as String,
      orderId: null == orderId
          ? _value.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as String,
      paymentStatus: null == paymentStatus
          ? _value.paymentStatus
          : paymentStatus // ignore: cast_nullable_to_non_nullable
              as String,
      paymentMethod: null == paymentMethod
          ? _value.paymentMethod
          : paymentMethod // ignore: cast_nullable_to_non_nullable
              as String,
      paymentDueDate: null == paymentDueDate
          ? _value.paymentDueDate
          : paymentDueDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      totalAmount: null == totalAmount
          ? _value.totalAmount
          : totalAmount // ignore: cast_nullable_to_non_nullable
              as double,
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
abstract class _$$ApiInvoiceImplCopyWith<$Res>
    implements $ApiInvoiceCopyWith<$Res> {
  factory _$$ApiInvoiceImplCopyWith(
          _$ApiInvoiceImpl value, $Res Function(_$ApiInvoiceImpl) then) =
      __$$ApiInvoiceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      @JsonKey(name: 'invoice_id') String invoiceId,
      @JsonKey(name: 'order_id') String orderId,
      @JsonKey(name: 'payment_status') String paymentStatus,
      @JsonKey(name: 'payment_method') String paymentMethod,
      @JsonKey(name: 'payment_due_date') DateTime paymentDueDate,
      @JsonKey(name: 'total_amount') double totalAmount,
      @JsonKey(name: 'created_at') DateTime? createdAt,
      @JsonKey(name: 'updated_at') DateTime? updatedAt});
}

/// @nodoc
class __$$ApiInvoiceImplCopyWithImpl<$Res>
    extends _$ApiInvoiceCopyWithImpl<$Res, _$ApiInvoiceImpl>
    implements _$$ApiInvoiceImplCopyWith<$Res> {
  __$$ApiInvoiceImplCopyWithImpl(
      _$ApiInvoiceImpl _value, $Res Function(_$ApiInvoiceImpl) _then)
      : super(_value, _then);

  /// Create a copy of ApiInvoice
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? invoiceId = null,
    Object? orderId = null,
    Object? paymentStatus = null,
    Object? paymentMethod = null,
    Object? paymentDueDate = null,
    Object? totalAmount = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$ApiInvoiceImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      invoiceId: null == invoiceId
          ? _value.invoiceId
          : invoiceId // ignore: cast_nullable_to_non_nullable
              as String,
      orderId: null == orderId
          ? _value.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as String,
      paymentStatus: null == paymentStatus
          ? _value.paymentStatus
          : paymentStatus // ignore: cast_nullable_to_non_nullable
              as String,
      paymentMethod: null == paymentMethod
          ? _value.paymentMethod
          : paymentMethod // ignore: cast_nullable_to_non_nullable
              as String,
      paymentDueDate: null == paymentDueDate
          ? _value.paymentDueDate
          : paymentDueDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      totalAmount: null == totalAmount
          ? _value.totalAmount
          : totalAmount // ignore: cast_nullable_to_non_nullable
              as double,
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
class _$ApiInvoiceImpl extends _ApiInvoice {
  const _$ApiInvoiceImpl(
      {required this.id,
      @JsonKey(name: 'invoice_id') required this.invoiceId,
      @JsonKey(name: 'order_id') required this.orderId,
      @JsonKey(name: 'payment_status') required this.paymentStatus,
      @JsonKey(name: 'payment_method') required this.paymentMethod,
      @JsonKey(name: 'payment_due_date') required this.paymentDueDate,
      @JsonKey(name: 'total_amount') required this.totalAmount,
      @JsonKey(name: 'created_at') this.createdAt,
      @JsonKey(name: 'updated_at') this.updatedAt})
      : super._();

  factory _$ApiInvoiceImpl.fromJson(Map<String, dynamic> json) =>
      _$$ApiInvoiceImplFromJson(json);

  @override
  final int id;
  @override
  @JsonKey(name: 'invoice_id')
  final String invoiceId;
  @override
  @JsonKey(name: 'order_id')
  final String orderId;
  @override
  @JsonKey(name: 'payment_status')
  final String paymentStatus;
  @override
  @JsonKey(name: 'payment_method')
  final String paymentMethod;
  @override
  @JsonKey(name: 'payment_due_date')
  final DateTime paymentDueDate;
  @override
  @JsonKey(name: 'total_amount')
  final double totalAmount;
  @override
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'ApiInvoice(id: $id, invoiceId: $invoiceId, orderId: $orderId, paymentStatus: $paymentStatus, paymentMethod: $paymentMethod, paymentDueDate: $paymentDueDate, totalAmount: $totalAmount, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ApiInvoiceImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.invoiceId, invoiceId) ||
                other.invoiceId == invoiceId) &&
            (identical(other.orderId, orderId) || other.orderId == orderId) &&
            (identical(other.paymentStatus, paymentStatus) ||
                other.paymentStatus == paymentStatus) &&
            (identical(other.paymentMethod, paymentMethod) ||
                other.paymentMethod == paymentMethod) &&
            (identical(other.paymentDueDate, paymentDueDate) ||
                other.paymentDueDate == paymentDueDate) &&
            (identical(other.totalAmount, totalAmount) ||
                other.totalAmount == totalAmount) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      invoiceId,
      orderId,
      paymentStatus,
      paymentMethod,
      paymentDueDate,
      totalAmount,
      createdAt,
      updatedAt);

  /// Create a copy of ApiInvoice
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ApiInvoiceImplCopyWith<_$ApiInvoiceImpl> get copyWith =>
      __$$ApiInvoiceImplCopyWithImpl<_$ApiInvoiceImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ApiInvoiceImplToJson(
      this,
    );
  }
}

abstract class _ApiInvoice extends ApiInvoice {
  const factory _ApiInvoice(
      {required final int id,
      @JsonKey(name: 'invoice_id') required final String invoiceId,
      @JsonKey(name: 'order_id') required final String orderId,
      @JsonKey(name: 'payment_status') required final String paymentStatus,
      @JsonKey(name: 'payment_method') required final String paymentMethod,
      @JsonKey(name: 'payment_due_date') required final DateTime paymentDueDate,
      @JsonKey(name: 'total_amount') required final double totalAmount,
      @JsonKey(name: 'created_at') final DateTime? createdAt,
      @JsonKey(name: 'updated_at')
      final DateTime? updatedAt}) = _$ApiInvoiceImpl;
  const _ApiInvoice._() : super._();

  factory _ApiInvoice.fromJson(Map<String, dynamic> json) =
      _$ApiInvoiceImpl.fromJson;

  @override
  int get id;
  @override
  @JsonKey(name: 'invoice_id')
  String get invoiceId;
  @override
  @JsonKey(name: 'order_id')
  String get orderId;
  @override
  @JsonKey(name: 'payment_status')
  String get paymentStatus;
  @override
  @JsonKey(name: 'payment_method')
  String get paymentMethod;
  @override
  @JsonKey(name: 'payment_due_date')
  DateTime get paymentDueDate;
  @override
  @JsonKey(name: 'total_amount')
  double get totalAmount;
  @override
  @JsonKey(name: 'created_at')
  DateTime? get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt;

  /// Create a copy of ApiInvoice
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ApiInvoiceImplCopyWith<_$ApiInvoiceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ApiInvoicesPagination _$ApiInvoicesPaginationFromJson(
    Map<String, dynamic> json) {
  return _ApiInvoicesPagination.fromJson(json);
}

/// @nodoc
mixin _$ApiInvoicesPagination {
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

  /// Serializes this ApiInvoicesPagination to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ApiInvoicesPagination
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ApiInvoicesPaginationCopyWith<ApiInvoicesPagination> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ApiInvoicesPaginationCopyWith<$Res> {
  factory $ApiInvoicesPaginationCopyWith(ApiInvoicesPagination value,
          $Res Function(ApiInvoicesPagination) then) =
      _$ApiInvoicesPaginationCopyWithImpl<$Res, ApiInvoicesPagination>;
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
class _$ApiInvoicesPaginationCopyWithImpl<$Res,
        $Val extends ApiInvoicesPagination>
    implements $ApiInvoicesPaginationCopyWith<$Res> {
  _$ApiInvoicesPaginationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ApiInvoicesPagination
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
abstract class _$$ApiInvoicesPaginationImplCopyWith<$Res>
    implements $ApiInvoicesPaginationCopyWith<$Res> {
  factory _$$ApiInvoicesPaginationImplCopyWith(
          _$ApiInvoicesPaginationImpl value,
          $Res Function(_$ApiInvoicesPaginationImpl) then) =
      __$$ApiInvoicesPaginationImplCopyWithImpl<$Res>;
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
class __$$ApiInvoicesPaginationImplCopyWithImpl<$Res>
    extends _$ApiInvoicesPaginationCopyWithImpl<$Res,
        _$ApiInvoicesPaginationImpl>
    implements _$$ApiInvoicesPaginationImplCopyWith<$Res> {
  __$$ApiInvoicesPaginationImplCopyWithImpl(_$ApiInvoicesPaginationImpl _value,
      $Res Function(_$ApiInvoicesPaginationImpl) _then)
      : super(_value, _then);

  /// Create a copy of ApiInvoicesPagination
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
    return _then(_$ApiInvoicesPaginationImpl(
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
class _$ApiInvoicesPaginationImpl extends _ApiInvoicesPagination {
  const _$ApiInvoicesPaginationImpl(
      {required this.page,
      required this.limit,
      required this.total,
      @JsonKey(name: 'total_pages') required this.totalPages,
      @JsonKey(name: 'has_next') required this.hasNext,
      @JsonKey(name: 'has_prev') required this.hasPrev,
      @JsonKey(name: 'next_page') this.nextPage,
      @JsonKey(name: 'prev_page') this.prevPage})
      : super._();

  factory _$ApiInvoicesPaginationImpl.fromJson(Map<String, dynamic> json) =>
      _$$ApiInvoicesPaginationImplFromJson(json);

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
    return 'ApiInvoicesPagination(page: $page, limit: $limit, total: $total, totalPages: $totalPages, hasNext: $hasNext, hasPrev: $hasPrev, nextPage: $nextPage, prevPage: $prevPage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ApiInvoicesPaginationImpl &&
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

  /// Create a copy of ApiInvoicesPagination
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ApiInvoicesPaginationImplCopyWith<_$ApiInvoicesPaginationImpl>
      get copyWith => __$$ApiInvoicesPaginationImplCopyWithImpl<
          _$ApiInvoicesPaginationImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ApiInvoicesPaginationImplToJson(
      this,
    );
  }
}

abstract class _ApiInvoicesPagination extends ApiInvoicesPagination {
  const factory _ApiInvoicesPagination(
          {required final int page,
          required final int limit,
          required final int total,
          @JsonKey(name: 'total_pages') required final int totalPages,
          @JsonKey(name: 'has_next') required final bool hasNext,
          @JsonKey(name: 'has_prev') required final bool hasPrev,
          @JsonKey(name: 'next_page') final int? nextPage,
          @JsonKey(name: 'prev_page') final int? prevPage}) =
      _$ApiInvoicesPaginationImpl;
  const _ApiInvoicesPagination._() : super._();

  factory _ApiInvoicesPagination.fromJson(Map<String, dynamic> json) =
      _$ApiInvoicesPaginationImpl.fromJson;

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

  /// Create a copy of ApiInvoicesPagination
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ApiInvoicesPaginationImplCopyWith<_$ApiInvoicesPaginationImpl>
      get copyWith => throw _privateConstructorUsedError;
}

ApiInvoicesResponse _$ApiInvoicesResponseFromJson(Map<String, dynamic> json) {
  return _ApiInvoicesResponse.fromJson(json);
}

/// @nodoc
mixin _$ApiInvoicesResponse {
  List<ApiInvoice> get data => throw _privateConstructorUsedError;
  ApiInvoicesPagination get pagination => throw _privateConstructorUsedError;

  /// Serializes this ApiInvoicesResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ApiInvoicesResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ApiInvoicesResponseCopyWith<ApiInvoicesResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ApiInvoicesResponseCopyWith<$Res> {
  factory $ApiInvoicesResponseCopyWith(
          ApiInvoicesResponse value, $Res Function(ApiInvoicesResponse) then) =
      _$ApiInvoicesResponseCopyWithImpl<$Res, ApiInvoicesResponse>;
  @useResult
  $Res call({List<ApiInvoice> data, ApiInvoicesPagination pagination});

  $ApiInvoicesPaginationCopyWith<$Res> get pagination;
}

/// @nodoc
class _$ApiInvoicesResponseCopyWithImpl<$Res, $Val extends ApiInvoicesResponse>
    implements $ApiInvoicesResponseCopyWith<$Res> {
  _$ApiInvoicesResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ApiInvoicesResponse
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
              as List<ApiInvoice>,
      pagination: null == pagination
          ? _value.pagination
          : pagination // ignore: cast_nullable_to_non_nullable
              as ApiInvoicesPagination,
    ) as $Val);
  }

  /// Create a copy of ApiInvoicesResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ApiInvoicesPaginationCopyWith<$Res> get pagination {
    return $ApiInvoicesPaginationCopyWith<$Res>(_value.pagination, (value) {
      return _then(_value.copyWith(pagination: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ApiInvoicesResponseImplCopyWith<$Res>
    implements $ApiInvoicesResponseCopyWith<$Res> {
  factory _$$ApiInvoicesResponseImplCopyWith(_$ApiInvoicesResponseImpl value,
          $Res Function(_$ApiInvoicesResponseImpl) then) =
      __$$ApiInvoicesResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<ApiInvoice> data, ApiInvoicesPagination pagination});

  @override
  $ApiInvoicesPaginationCopyWith<$Res> get pagination;
}

/// @nodoc
class __$$ApiInvoicesResponseImplCopyWithImpl<$Res>
    extends _$ApiInvoicesResponseCopyWithImpl<$Res, _$ApiInvoicesResponseImpl>
    implements _$$ApiInvoicesResponseImplCopyWith<$Res> {
  __$$ApiInvoicesResponseImplCopyWithImpl(_$ApiInvoicesResponseImpl _value,
      $Res Function(_$ApiInvoicesResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of ApiInvoicesResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? pagination = null,
  }) {
    return _then(_$ApiInvoicesResponseImpl(
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<ApiInvoice>,
      pagination: null == pagination
          ? _value.pagination
          : pagination // ignore: cast_nullable_to_non_nullable
              as ApiInvoicesPagination,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ApiInvoicesResponseImpl extends _ApiInvoicesResponse {
  const _$ApiInvoicesResponseImpl(
      {required final List<ApiInvoice> data, required this.pagination})
      : _data = data,
        super._();

  factory _$ApiInvoicesResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$ApiInvoicesResponseImplFromJson(json);

  final List<ApiInvoice> _data;
  @override
  List<ApiInvoice> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  final ApiInvoicesPagination pagination;

  @override
  String toString() {
    return 'ApiInvoicesResponse(data: $data, pagination: $pagination)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ApiInvoicesResponseImpl &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            (identical(other.pagination, pagination) ||
                other.pagination == pagination));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_data), pagination);

  /// Create a copy of ApiInvoicesResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ApiInvoicesResponseImplCopyWith<_$ApiInvoicesResponseImpl> get copyWith =>
      __$$ApiInvoicesResponseImplCopyWithImpl<_$ApiInvoicesResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ApiInvoicesResponseImplToJson(
      this,
    );
  }
}

abstract class _ApiInvoicesResponse extends ApiInvoicesResponse {
  const factory _ApiInvoicesResponse(
          {required final List<ApiInvoice> data,
          required final ApiInvoicesPagination pagination}) =
      _$ApiInvoicesResponseImpl;
  const _ApiInvoicesResponse._() : super._();

  factory _ApiInvoicesResponse.fromJson(Map<String, dynamic> json) =
      _$ApiInvoicesResponseImpl.fromJson;

  @override
  List<ApiInvoice> get data;
  @override
  ApiInvoicesPagination get pagination;

  /// Create a copy of ApiInvoicesResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ApiInvoicesResponseImplCopyWith<_$ApiInvoicesResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
