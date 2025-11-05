// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'invoice_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$InvoiceEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int? page, int? limit) fetchRequested,
    required TResult Function() loadMoreRequested,
    required TResult Function(int? limit) refreshRequested,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int? page, int? limit)? fetchRequested,
    TResult? Function()? loadMoreRequested,
    TResult? Function(int? limit)? refreshRequested,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int? page, int? limit)? fetchRequested,
    TResult Function()? loadMoreRequested,
    TResult Function(int? limit)? refreshRequested,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(InvoiceFetchRequested value) fetchRequested,
    required TResult Function(InvoiceLoadMoreRequested value) loadMoreRequested,
    required TResult Function(InvoiceRefreshRequested value) refreshRequested,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(InvoiceFetchRequested value)? fetchRequested,
    TResult? Function(InvoiceLoadMoreRequested value)? loadMoreRequested,
    TResult? Function(InvoiceRefreshRequested value)? refreshRequested,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(InvoiceFetchRequested value)? fetchRequested,
    TResult Function(InvoiceLoadMoreRequested value)? loadMoreRequested,
    TResult Function(InvoiceRefreshRequested value)? refreshRequested,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InvoiceEventCopyWith<$Res> {
  factory $InvoiceEventCopyWith(
          InvoiceEvent value, $Res Function(InvoiceEvent) then) =
      _$InvoiceEventCopyWithImpl<$Res, InvoiceEvent>;
}

/// @nodoc
class _$InvoiceEventCopyWithImpl<$Res, $Val extends InvoiceEvent>
    implements $InvoiceEventCopyWith<$Res> {
  _$InvoiceEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InvoiceEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$InvoiceFetchRequestedImplCopyWith<$Res> {
  factory _$$InvoiceFetchRequestedImplCopyWith(
          _$InvoiceFetchRequestedImpl value,
          $Res Function(_$InvoiceFetchRequestedImpl) then) =
      __$$InvoiceFetchRequestedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int? page, int? limit});
}

/// @nodoc
class __$$InvoiceFetchRequestedImplCopyWithImpl<$Res>
    extends _$InvoiceEventCopyWithImpl<$Res, _$InvoiceFetchRequestedImpl>
    implements _$$InvoiceFetchRequestedImplCopyWith<$Res> {
  __$$InvoiceFetchRequestedImplCopyWithImpl(_$InvoiceFetchRequestedImpl _value,
      $Res Function(_$InvoiceFetchRequestedImpl) _then)
      : super(_value, _then);

  /// Create a copy of InvoiceEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? page = freezed,
    Object? limit = freezed,
  }) {
    return _then(_$InvoiceFetchRequestedImpl(
      page: freezed == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as int?,
      limit: freezed == limit
          ? _value.limit
          : limit // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class _$InvoiceFetchRequestedImpl implements InvoiceFetchRequested {
  const _$InvoiceFetchRequestedImpl({this.page, this.limit});

  @override
  final int? page;
  @override
  final int? limit;

  @override
  String toString() {
    return 'InvoiceEvent.fetchRequested(page: $page, limit: $limit)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InvoiceFetchRequestedImpl &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.limit, limit) || other.limit == limit));
  }

  @override
  int get hashCode => Object.hash(runtimeType, page, limit);

  /// Create a copy of InvoiceEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InvoiceFetchRequestedImplCopyWith<_$InvoiceFetchRequestedImpl>
      get copyWith => __$$InvoiceFetchRequestedImplCopyWithImpl<
          _$InvoiceFetchRequestedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int? page, int? limit) fetchRequested,
    required TResult Function() loadMoreRequested,
    required TResult Function(int? limit) refreshRequested,
  }) {
    return fetchRequested(page, limit);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int? page, int? limit)? fetchRequested,
    TResult? Function()? loadMoreRequested,
    TResult? Function(int? limit)? refreshRequested,
  }) {
    return fetchRequested?.call(page, limit);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int? page, int? limit)? fetchRequested,
    TResult Function()? loadMoreRequested,
    TResult Function(int? limit)? refreshRequested,
    required TResult orElse(),
  }) {
    if (fetchRequested != null) {
      return fetchRequested(page, limit);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(InvoiceFetchRequested value) fetchRequested,
    required TResult Function(InvoiceLoadMoreRequested value) loadMoreRequested,
    required TResult Function(InvoiceRefreshRequested value) refreshRequested,
  }) {
    return fetchRequested(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(InvoiceFetchRequested value)? fetchRequested,
    TResult? Function(InvoiceLoadMoreRequested value)? loadMoreRequested,
    TResult? Function(InvoiceRefreshRequested value)? refreshRequested,
  }) {
    return fetchRequested?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(InvoiceFetchRequested value)? fetchRequested,
    TResult Function(InvoiceLoadMoreRequested value)? loadMoreRequested,
    TResult Function(InvoiceRefreshRequested value)? refreshRequested,
    required TResult orElse(),
  }) {
    if (fetchRequested != null) {
      return fetchRequested(this);
    }
    return orElse();
  }
}

abstract class InvoiceFetchRequested implements InvoiceEvent {
  const factory InvoiceFetchRequested({final int? page, final int? limit}) =
      _$InvoiceFetchRequestedImpl;

  int? get page;
  int? get limit;

  /// Create a copy of InvoiceEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InvoiceFetchRequestedImplCopyWith<_$InvoiceFetchRequestedImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$InvoiceLoadMoreRequestedImplCopyWith<$Res> {
  factory _$$InvoiceLoadMoreRequestedImplCopyWith(
          _$InvoiceLoadMoreRequestedImpl value,
          $Res Function(_$InvoiceLoadMoreRequestedImpl) then) =
      __$$InvoiceLoadMoreRequestedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$InvoiceLoadMoreRequestedImplCopyWithImpl<$Res>
    extends _$InvoiceEventCopyWithImpl<$Res, _$InvoiceLoadMoreRequestedImpl>
    implements _$$InvoiceLoadMoreRequestedImplCopyWith<$Res> {
  __$$InvoiceLoadMoreRequestedImplCopyWithImpl(
      _$InvoiceLoadMoreRequestedImpl _value,
      $Res Function(_$InvoiceLoadMoreRequestedImpl) _then)
      : super(_value, _then);

  /// Create a copy of InvoiceEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$InvoiceLoadMoreRequestedImpl implements InvoiceLoadMoreRequested {
  const _$InvoiceLoadMoreRequestedImpl();

  @override
  String toString() {
    return 'InvoiceEvent.loadMoreRequested()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InvoiceLoadMoreRequestedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int? page, int? limit) fetchRequested,
    required TResult Function() loadMoreRequested,
    required TResult Function(int? limit) refreshRequested,
  }) {
    return loadMoreRequested();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int? page, int? limit)? fetchRequested,
    TResult? Function()? loadMoreRequested,
    TResult? Function(int? limit)? refreshRequested,
  }) {
    return loadMoreRequested?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int? page, int? limit)? fetchRequested,
    TResult Function()? loadMoreRequested,
    TResult Function(int? limit)? refreshRequested,
    required TResult orElse(),
  }) {
    if (loadMoreRequested != null) {
      return loadMoreRequested();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(InvoiceFetchRequested value) fetchRequested,
    required TResult Function(InvoiceLoadMoreRequested value) loadMoreRequested,
    required TResult Function(InvoiceRefreshRequested value) refreshRequested,
  }) {
    return loadMoreRequested(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(InvoiceFetchRequested value)? fetchRequested,
    TResult? Function(InvoiceLoadMoreRequested value)? loadMoreRequested,
    TResult? Function(InvoiceRefreshRequested value)? refreshRequested,
  }) {
    return loadMoreRequested?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(InvoiceFetchRequested value)? fetchRequested,
    TResult Function(InvoiceLoadMoreRequested value)? loadMoreRequested,
    TResult Function(InvoiceRefreshRequested value)? refreshRequested,
    required TResult orElse(),
  }) {
    if (loadMoreRequested != null) {
      return loadMoreRequested(this);
    }
    return orElse();
  }
}

abstract class InvoiceLoadMoreRequested implements InvoiceEvent {
  const factory InvoiceLoadMoreRequested() = _$InvoiceLoadMoreRequestedImpl;
}

/// @nodoc
abstract class _$$InvoiceRefreshRequestedImplCopyWith<$Res> {
  factory _$$InvoiceRefreshRequestedImplCopyWith(
          _$InvoiceRefreshRequestedImpl value,
          $Res Function(_$InvoiceRefreshRequestedImpl) then) =
      __$$InvoiceRefreshRequestedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int? limit});
}

/// @nodoc
class __$$InvoiceRefreshRequestedImplCopyWithImpl<$Res>
    extends _$InvoiceEventCopyWithImpl<$Res, _$InvoiceRefreshRequestedImpl>
    implements _$$InvoiceRefreshRequestedImplCopyWith<$Res> {
  __$$InvoiceRefreshRequestedImplCopyWithImpl(
      _$InvoiceRefreshRequestedImpl _value,
      $Res Function(_$InvoiceRefreshRequestedImpl) _then)
      : super(_value, _then);

  /// Create a copy of InvoiceEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? limit = freezed,
  }) {
    return _then(_$InvoiceRefreshRequestedImpl(
      limit: freezed == limit
          ? _value.limit
          : limit // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class _$InvoiceRefreshRequestedImpl implements InvoiceRefreshRequested {
  const _$InvoiceRefreshRequestedImpl({this.limit});

  @override
  final int? limit;

  @override
  String toString() {
    return 'InvoiceEvent.refreshRequested(limit: $limit)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InvoiceRefreshRequestedImpl &&
            (identical(other.limit, limit) || other.limit == limit));
  }

  @override
  int get hashCode => Object.hash(runtimeType, limit);

  /// Create a copy of InvoiceEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InvoiceRefreshRequestedImplCopyWith<_$InvoiceRefreshRequestedImpl>
      get copyWith => __$$InvoiceRefreshRequestedImplCopyWithImpl<
          _$InvoiceRefreshRequestedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int? page, int? limit) fetchRequested,
    required TResult Function() loadMoreRequested,
    required TResult Function(int? limit) refreshRequested,
  }) {
    return refreshRequested(limit);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int? page, int? limit)? fetchRequested,
    TResult? Function()? loadMoreRequested,
    TResult? Function(int? limit)? refreshRequested,
  }) {
    return refreshRequested?.call(limit);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int? page, int? limit)? fetchRequested,
    TResult Function()? loadMoreRequested,
    TResult Function(int? limit)? refreshRequested,
    required TResult orElse(),
  }) {
    if (refreshRequested != null) {
      return refreshRequested(limit);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(InvoiceFetchRequested value) fetchRequested,
    required TResult Function(InvoiceLoadMoreRequested value) loadMoreRequested,
    required TResult Function(InvoiceRefreshRequested value) refreshRequested,
  }) {
    return refreshRequested(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(InvoiceFetchRequested value)? fetchRequested,
    TResult? Function(InvoiceLoadMoreRequested value)? loadMoreRequested,
    TResult? Function(InvoiceRefreshRequested value)? refreshRequested,
  }) {
    return refreshRequested?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(InvoiceFetchRequested value)? fetchRequested,
    TResult Function(InvoiceLoadMoreRequested value)? loadMoreRequested,
    TResult Function(InvoiceRefreshRequested value)? refreshRequested,
    required TResult orElse(),
  }) {
    if (refreshRequested != null) {
      return refreshRequested(this);
    }
    return orElse();
  }
}

abstract class InvoiceRefreshRequested implements InvoiceEvent {
  const factory InvoiceRefreshRequested({final int? limit}) =
      _$InvoiceRefreshRequestedImpl;

  int? get limit;

  /// Create a copy of InvoiceEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InvoiceRefreshRequestedImplCopyWith<_$InvoiceRefreshRequestedImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$InvoiceState {
  List<ApiInvoice> get invoices => throw _privateConstructorUsedError;
  ApiInvoicesPagination? get pagination => throw _privateConstructorUsedError;
  bool get isLoading => throw _privateConstructorUsedError;
  bool get isLoadingMore => throw _privateConstructorUsedError;
  bool get hasError => throw _privateConstructorUsedError;
  String get errorMessage => throw _privateConstructorUsedError;
  int get currentPage => throw _privateConstructorUsedError;
  int get pageSize => throw _privateConstructorUsedError;
  bool get hasReachedMax => throw _privateConstructorUsedError;

  /// Create a copy of InvoiceState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InvoiceStateCopyWith<InvoiceState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InvoiceStateCopyWith<$Res> {
  factory $InvoiceStateCopyWith(
          InvoiceState value, $Res Function(InvoiceState) then) =
      _$InvoiceStateCopyWithImpl<$Res, InvoiceState>;
  @useResult
  $Res call(
      {List<ApiInvoice> invoices,
      ApiInvoicesPagination? pagination,
      bool isLoading,
      bool isLoadingMore,
      bool hasError,
      String errorMessage,
      int currentPage,
      int pageSize,
      bool hasReachedMax});

  $ApiInvoicesPaginationCopyWith<$Res>? get pagination;
}

/// @nodoc
class _$InvoiceStateCopyWithImpl<$Res, $Val extends InvoiceState>
    implements $InvoiceStateCopyWith<$Res> {
  _$InvoiceStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InvoiceState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? invoices = null,
    Object? pagination = freezed,
    Object? isLoading = null,
    Object? isLoadingMore = null,
    Object? hasError = null,
    Object? errorMessage = null,
    Object? currentPage = null,
    Object? pageSize = null,
    Object? hasReachedMax = null,
  }) {
    return _then(_value.copyWith(
      invoices: null == invoices
          ? _value.invoices
          : invoices // ignore: cast_nullable_to_non_nullable
              as List<ApiInvoice>,
      pagination: freezed == pagination
          ? _value.pagination
          : pagination // ignore: cast_nullable_to_non_nullable
              as ApiInvoicesPagination?,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isLoadingMore: null == isLoadingMore
          ? _value.isLoadingMore
          : isLoadingMore // ignore: cast_nullable_to_non_nullable
              as bool,
      hasError: null == hasError
          ? _value.hasError
          : hasError // ignore: cast_nullable_to_non_nullable
              as bool,
      errorMessage: null == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String,
      currentPage: null == currentPage
          ? _value.currentPage
          : currentPage // ignore: cast_nullable_to_non_nullable
              as int,
      pageSize: null == pageSize
          ? _value.pageSize
          : pageSize // ignore: cast_nullable_to_non_nullable
              as int,
      hasReachedMax: null == hasReachedMax
          ? _value.hasReachedMax
          : hasReachedMax // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }

  /// Create a copy of InvoiceState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ApiInvoicesPaginationCopyWith<$Res>? get pagination {
    if (_value.pagination == null) {
      return null;
    }

    return $ApiInvoicesPaginationCopyWith<$Res>(_value.pagination!, (value) {
      return _then(_value.copyWith(pagination: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$InvoiceStateImplCopyWith<$Res>
    implements $InvoiceStateCopyWith<$Res> {
  factory _$$InvoiceStateImplCopyWith(
          _$InvoiceStateImpl value, $Res Function(_$InvoiceStateImpl) then) =
      __$$InvoiceStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<ApiInvoice> invoices,
      ApiInvoicesPagination? pagination,
      bool isLoading,
      bool isLoadingMore,
      bool hasError,
      String errorMessage,
      int currentPage,
      int pageSize,
      bool hasReachedMax});

  @override
  $ApiInvoicesPaginationCopyWith<$Res>? get pagination;
}

/// @nodoc
class __$$InvoiceStateImplCopyWithImpl<$Res>
    extends _$InvoiceStateCopyWithImpl<$Res, _$InvoiceStateImpl>
    implements _$$InvoiceStateImplCopyWith<$Res> {
  __$$InvoiceStateImplCopyWithImpl(
      _$InvoiceStateImpl _value, $Res Function(_$InvoiceStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of InvoiceState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? invoices = null,
    Object? pagination = freezed,
    Object? isLoading = null,
    Object? isLoadingMore = null,
    Object? hasError = null,
    Object? errorMessage = null,
    Object? currentPage = null,
    Object? pageSize = null,
    Object? hasReachedMax = null,
  }) {
    return _then(_$InvoiceStateImpl(
      invoices: null == invoices
          ? _value._invoices
          : invoices // ignore: cast_nullable_to_non_nullable
              as List<ApiInvoice>,
      pagination: freezed == pagination
          ? _value.pagination
          : pagination // ignore: cast_nullable_to_non_nullable
              as ApiInvoicesPagination?,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isLoadingMore: null == isLoadingMore
          ? _value.isLoadingMore
          : isLoadingMore // ignore: cast_nullable_to_non_nullable
              as bool,
      hasError: null == hasError
          ? _value.hasError
          : hasError // ignore: cast_nullable_to_non_nullable
              as bool,
      errorMessage: null == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String,
      currentPage: null == currentPage
          ? _value.currentPage
          : currentPage // ignore: cast_nullable_to_non_nullable
              as int,
      pageSize: null == pageSize
          ? _value.pageSize
          : pageSize // ignore: cast_nullable_to_non_nullable
              as int,
      hasReachedMax: null == hasReachedMax
          ? _value.hasReachedMax
          : hasReachedMax // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$InvoiceStateImpl implements _InvoiceState {
  const _$InvoiceStateImpl(
      {required final List<ApiInvoice> invoices,
      required this.pagination,
      required this.isLoading,
      required this.isLoadingMore,
      required this.hasError,
      required this.errorMessage,
      required this.currentPage,
      required this.pageSize,
      required this.hasReachedMax})
      : _invoices = invoices;

  final List<ApiInvoice> _invoices;
  @override
  List<ApiInvoice> get invoices {
    if (_invoices is EqualUnmodifiableListView) return _invoices;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_invoices);
  }

  @override
  final ApiInvoicesPagination? pagination;
  @override
  final bool isLoading;
  @override
  final bool isLoadingMore;
  @override
  final bool hasError;
  @override
  final String errorMessage;
  @override
  final int currentPage;
  @override
  final int pageSize;
  @override
  final bool hasReachedMax;

  @override
  String toString() {
    return 'InvoiceState(invoices: $invoices, pagination: $pagination, isLoading: $isLoading, isLoadingMore: $isLoadingMore, hasError: $hasError, errorMessage: $errorMessage, currentPage: $currentPage, pageSize: $pageSize, hasReachedMax: $hasReachedMax)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InvoiceStateImpl &&
            const DeepCollectionEquality().equals(other._invoices, _invoices) &&
            (identical(other.pagination, pagination) ||
                other.pagination == pagination) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isLoadingMore, isLoadingMore) ||
                other.isLoadingMore == isLoadingMore) &&
            (identical(other.hasError, hasError) ||
                other.hasError == hasError) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.currentPage, currentPage) ||
                other.currentPage == currentPage) &&
            (identical(other.pageSize, pageSize) ||
                other.pageSize == pageSize) &&
            (identical(other.hasReachedMax, hasReachedMax) ||
                other.hasReachedMax == hasReachedMax));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_invoices),
      pagination,
      isLoading,
      isLoadingMore,
      hasError,
      errorMessage,
      currentPage,
      pageSize,
      hasReachedMax);

  /// Create a copy of InvoiceState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InvoiceStateImplCopyWith<_$InvoiceStateImpl> get copyWith =>
      __$$InvoiceStateImplCopyWithImpl<_$InvoiceStateImpl>(this, _$identity);
}

abstract class _InvoiceState implements InvoiceState {
  const factory _InvoiceState(
      {required final List<ApiInvoice> invoices,
      required final ApiInvoicesPagination? pagination,
      required final bool isLoading,
      required final bool isLoadingMore,
      required final bool hasError,
      required final String errorMessage,
      required final int currentPage,
      required final int pageSize,
      required final bool hasReachedMax}) = _$InvoiceStateImpl;

  @override
  List<ApiInvoice> get invoices;
  @override
  ApiInvoicesPagination? get pagination;
  @override
  bool get isLoading;
  @override
  bool get isLoadingMore;
  @override
  bool get hasError;
  @override
  String get errorMessage;
  @override
  int get currentPage;
  @override
  int get pageSize;
  @override
  bool get hasReachedMax;

  /// Create a copy of InvoiceState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InvoiceStateImplCopyWith<_$InvoiceStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
