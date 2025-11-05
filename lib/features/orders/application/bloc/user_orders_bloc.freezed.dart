// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_orders_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$UserOrdersEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int? page, int? limit) fetchRequested,
    required TResult Function() loadMoreRequested,
    required TResult Function(int? limit) refreshRequested,
    required TResult Function(String orderId) orderItemsFetchRequested,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int? page, int? limit)? fetchRequested,
    TResult? Function()? loadMoreRequested,
    TResult? Function(int? limit)? refreshRequested,
    TResult? Function(String orderId)? orderItemsFetchRequested,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int? page, int? limit)? fetchRequested,
    TResult Function()? loadMoreRequested,
    TResult Function(int? limit)? refreshRequested,
    TResult Function(String orderId)? orderItemsFetchRequested,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(UserOrdersFetchRequested value) fetchRequested,
    required TResult Function(UserOrdersLoadMoreRequested value)
        loadMoreRequested,
    required TResult Function(UserOrdersRefreshRequested value)
        refreshRequested,
    required TResult Function(UserOrderItemsFetchRequested value)
        orderItemsFetchRequested,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(UserOrdersFetchRequested value)? fetchRequested,
    TResult? Function(UserOrdersLoadMoreRequested value)? loadMoreRequested,
    TResult? Function(UserOrdersRefreshRequested value)? refreshRequested,
    TResult? Function(UserOrderItemsFetchRequested value)?
        orderItemsFetchRequested,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(UserOrdersFetchRequested value)? fetchRequested,
    TResult Function(UserOrdersLoadMoreRequested value)? loadMoreRequested,
    TResult Function(UserOrdersRefreshRequested value)? refreshRequested,
    TResult Function(UserOrderItemsFetchRequested value)?
        orderItemsFetchRequested,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserOrdersEventCopyWith<$Res> {
  factory $UserOrdersEventCopyWith(
          UserOrdersEvent value, $Res Function(UserOrdersEvent) then) =
      _$UserOrdersEventCopyWithImpl<$Res, UserOrdersEvent>;
}

/// @nodoc
class _$UserOrdersEventCopyWithImpl<$Res, $Val extends UserOrdersEvent>
    implements $UserOrdersEventCopyWith<$Res> {
  _$UserOrdersEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserOrdersEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$UserOrdersFetchRequestedImplCopyWith<$Res> {
  factory _$$UserOrdersFetchRequestedImplCopyWith(
          _$UserOrdersFetchRequestedImpl value,
          $Res Function(_$UserOrdersFetchRequestedImpl) then) =
      __$$UserOrdersFetchRequestedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int? page, int? limit});
}

/// @nodoc
class __$$UserOrdersFetchRequestedImplCopyWithImpl<$Res>
    extends _$UserOrdersEventCopyWithImpl<$Res, _$UserOrdersFetchRequestedImpl>
    implements _$$UserOrdersFetchRequestedImplCopyWith<$Res> {
  __$$UserOrdersFetchRequestedImplCopyWithImpl(
      _$UserOrdersFetchRequestedImpl _value,
      $Res Function(_$UserOrdersFetchRequestedImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserOrdersEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? page = freezed,
    Object? limit = freezed,
  }) {
    return _then(_$UserOrdersFetchRequestedImpl(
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

class _$UserOrdersFetchRequestedImpl implements UserOrdersFetchRequested {
  const _$UserOrdersFetchRequestedImpl({this.page, this.limit});

  @override
  final int? page;
  @override
  final int? limit;

  @override
  String toString() {
    return 'UserOrdersEvent.fetchRequested(page: $page, limit: $limit)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserOrdersFetchRequestedImpl &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.limit, limit) || other.limit == limit));
  }

  @override
  int get hashCode => Object.hash(runtimeType, page, limit);

  /// Create a copy of UserOrdersEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserOrdersFetchRequestedImplCopyWith<_$UserOrdersFetchRequestedImpl>
      get copyWith => __$$UserOrdersFetchRequestedImplCopyWithImpl<
          _$UserOrdersFetchRequestedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int? page, int? limit) fetchRequested,
    required TResult Function() loadMoreRequested,
    required TResult Function(int? limit) refreshRequested,
    required TResult Function(String orderId) orderItemsFetchRequested,
  }) {
    return fetchRequested(page, limit);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int? page, int? limit)? fetchRequested,
    TResult? Function()? loadMoreRequested,
    TResult? Function(int? limit)? refreshRequested,
    TResult? Function(String orderId)? orderItemsFetchRequested,
  }) {
    return fetchRequested?.call(page, limit);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int? page, int? limit)? fetchRequested,
    TResult Function()? loadMoreRequested,
    TResult Function(int? limit)? refreshRequested,
    TResult Function(String orderId)? orderItemsFetchRequested,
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
    required TResult Function(UserOrdersFetchRequested value) fetchRequested,
    required TResult Function(UserOrdersLoadMoreRequested value)
        loadMoreRequested,
    required TResult Function(UserOrdersRefreshRequested value)
        refreshRequested,
    required TResult Function(UserOrderItemsFetchRequested value)
        orderItemsFetchRequested,
  }) {
    return fetchRequested(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(UserOrdersFetchRequested value)? fetchRequested,
    TResult? Function(UserOrdersLoadMoreRequested value)? loadMoreRequested,
    TResult? Function(UserOrdersRefreshRequested value)? refreshRequested,
    TResult? Function(UserOrderItemsFetchRequested value)?
        orderItemsFetchRequested,
  }) {
    return fetchRequested?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(UserOrdersFetchRequested value)? fetchRequested,
    TResult Function(UserOrdersLoadMoreRequested value)? loadMoreRequested,
    TResult Function(UserOrdersRefreshRequested value)? refreshRequested,
    TResult Function(UserOrderItemsFetchRequested value)?
        orderItemsFetchRequested,
    required TResult orElse(),
  }) {
    if (fetchRequested != null) {
      return fetchRequested(this);
    }
    return orElse();
  }
}

abstract class UserOrdersFetchRequested implements UserOrdersEvent {
  const factory UserOrdersFetchRequested({final int? page, final int? limit}) =
      _$UserOrdersFetchRequestedImpl;

  int? get page;
  int? get limit;

  /// Create a copy of UserOrdersEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserOrdersFetchRequestedImplCopyWith<_$UserOrdersFetchRequestedImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UserOrdersLoadMoreRequestedImplCopyWith<$Res> {
  factory _$$UserOrdersLoadMoreRequestedImplCopyWith(
          _$UserOrdersLoadMoreRequestedImpl value,
          $Res Function(_$UserOrdersLoadMoreRequestedImpl) then) =
      __$$UserOrdersLoadMoreRequestedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$UserOrdersLoadMoreRequestedImplCopyWithImpl<$Res>
    extends _$UserOrdersEventCopyWithImpl<$Res,
        _$UserOrdersLoadMoreRequestedImpl>
    implements _$$UserOrdersLoadMoreRequestedImplCopyWith<$Res> {
  __$$UserOrdersLoadMoreRequestedImplCopyWithImpl(
      _$UserOrdersLoadMoreRequestedImpl _value,
      $Res Function(_$UserOrdersLoadMoreRequestedImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserOrdersEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$UserOrdersLoadMoreRequestedImpl implements UserOrdersLoadMoreRequested {
  const _$UserOrdersLoadMoreRequestedImpl();

  @override
  String toString() {
    return 'UserOrdersEvent.loadMoreRequested()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserOrdersLoadMoreRequestedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int? page, int? limit) fetchRequested,
    required TResult Function() loadMoreRequested,
    required TResult Function(int? limit) refreshRequested,
    required TResult Function(String orderId) orderItemsFetchRequested,
  }) {
    return loadMoreRequested();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int? page, int? limit)? fetchRequested,
    TResult? Function()? loadMoreRequested,
    TResult? Function(int? limit)? refreshRequested,
    TResult? Function(String orderId)? orderItemsFetchRequested,
  }) {
    return loadMoreRequested?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int? page, int? limit)? fetchRequested,
    TResult Function()? loadMoreRequested,
    TResult Function(int? limit)? refreshRequested,
    TResult Function(String orderId)? orderItemsFetchRequested,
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
    required TResult Function(UserOrdersFetchRequested value) fetchRequested,
    required TResult Function(UserOrdersLoadMoreRequested value)
        loadMoreRequested,
    required TResult Function(UserOrdersRefreshRequested value)
        refreshRequested,
    required TResult Function(UserOrderItemsFetchRequested value)
        orderItemsFetchRequested,
  }) {
    return loadMoreRequested(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(UserOrdersFetchRequested value)? fetchRequested,
    TResult? Function(UserOrdersLoadMoreRequested value)? loadMoreRequested,
    TResult? Function(UserOrdersRefreshRequested value)? refreshRequested,
    TResult? Function(UserOrderItemsFetchRequested value)?
        orderItemsFetchRequested,
  }) {
    return loadMoreRequested?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(UserOrdersFetchRequested value)? fetchRequested,
    TResult Function(UserOrdersLoadMoreRequested value)? loadMoreRequested,
    TResult Function(UserOrdersRefreshRequested value)? refreshRequested,
    TResult Function(UserOrderItemsFetchRequested value)?
        orderItemsFetchRequested,
    required TResult orElse(),
  }) {
    if (loadMoreRequested != null) {
      return loadMoreRequested(this);
    }
    return orElse();
  }
}

abstract class UserOrdersLoadMoreRequested implements UserOrdersEvent {
  const factory UserOrdersLoadMoreRequested() =
      _$UserOrdersLoadMoreRequestedImpl;
}

/// @nodoc
abstract class _$$UserOrdersRefreshRequestedImplCopyWith<$Res> {
  factory _$$UserOrdersRefreshRequestedImplCopyWith(
          _$UserOrdersRefreshRequestedImpl value,
          $Res Function(_$UserOrdersRefreshRequestedImpl) then) =
      __$$UserOrdersRefreshRequestedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int? limit});
}

/// @nodoc
class __$$UserOrdersRefreshRequestedImplCopyWithImpl<$Res>
    extends _$UserOrdersEventCopyWithImpl<$Res,
        _$UserOrdersRefreshRequestedImpl>
    implements _$$UserOrdersRefreshRequestedImplCopyWith<$Res> {
  __$$UserOrdersRefreshRequestedImplCopyWithImpl(
      _$UserOrdersRefreshRequestedImpl _value,
      $Res Function(_$UserOrdersRefreshRequestedImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserOrdersEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? limit = freezed,
  }) {
    return _then(_$UserOrdersRefreshRequestedImpl(
      limit: freezed == limit
          ? _value.limit
          : limit // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class _$UserOrdersRefreshRequestedImpl implements UserOrdersRefreshRequested {
  const _$UserOrdersRefreshRequestedImpl({this.limit});

  @override
  final int? limit;

  @override
  String toString() {
    return 'UserOrdersEvent.refreshRequested(limit: $limit)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserOrdersRefreshRequestedImpl &&
            (identical(other.limit, limit) || other.limit == limit));
  }

  @override
  int get hashCode => Object.hash(runtimeType, limit);

  /// Create a copy of UserOrdersEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserOrdersRefreshRequestedImplCopyWith<_$UserOrdersRefreshRequestedImpl>
      get copyWith => __$$UserOrdersRefreshRequestedImplCopyWithImpl<
          _$UserOrdersRefreshRequestedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int? page, int? limit) fetchRequested,
    required TResult Function() loadMoreRequested,
    required TResult Function(int? limit) refreshRequested,
    required TResult Function(String orderId) orderItemsFetchRequested,
  }) {
    return refreshRequested(limit);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int? page, int? limit)? fetchRequested,
    TResult? Function()? loadMoreRequested,
    TResult? Function(int? limit)? refreshRequested,
    TResult? Function(String orderId)? orderItemsFetchRequested,
  }) {
    return refreshRequested?.call(limit);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int? page, int? limit)? fetchRequested,
    TResult Function()? loadMoreRequested,
    TResult Function(int? limit)? refreshRequested,
    TResult Function(String orderId)? orderItemsFetchRequested,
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
    required TResult Function(UserOrdersFetchRequested value) fetchRequested,
    required TResult Function(UserOrdersLoadMoreRequested value)
        loadMoreRequested,
    required TResult Function(UserOrdersRefreshRequested value)
        refreshRequested,
    required TResult Function(UserOrderItemsFetchRequested value)
        orderItemsFetchRequested,
  }) {
    return refreshRequested(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(UserOrdersFetchRequested value)? fetchRequested,
    TResult? Function(UserOrdersLoadMoreRequested value)? loadMoreRequested,
    TResult? Function(UserOrdersRefreshRequested value)? refreshRequested,
    TResult? Function(UserOrderItemsFetchRequested value)?
        orderItemsFetchRequested,
  }) {
    return refreshRequested?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(UserOrdersFetchRequested value)? fetchRequested,
    TResult Function(UserOrdersLoadMoreRequested value)? loadMoreRequested,
    TResult Function(UserOrdersRefreshRequested value)? refreshRequested,
    TResult Function(UserOrderItemsFetchRequested value)?
        orderItemsFetchRequested,
    required TResult orElse(),
  }) {
    if (refreshRequested != null) {
      return refreshRequested(this);
    }
    return orElse();
  }
}

abstract class UserOrdersRefreshRequested implements UserOrdersEvent {
  const factory UserOrdersRefreshRequested({final int? limit}) =
      _$UserOrdersRefreshRequestedImpl;

  int? get limit;

  /// Create a copy of UserOrdersEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserOrdersRefreshRequestedImplCopyWith<_$UserOrdersRefreshRequestedImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UserOrderItemsFetchRequestedImplCopyWith<$Res> {
  factory _$$UserOrderItemsFetchRequestedImplCopyWith(
          _$UserOrderItemsFetchRequestedImpl value,
          $Res Function(_$UserOrderItemsFetchRequestedImpl) then) =
      __$$UserOrderItemsFetchRequestedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String orderId});
}

/// @nodoc
class __$$UserOrderItemsFetchRequestedImplCopyWithImpl<$Res>
    extends _$UserOrdersEventCopyWithImpl<$Res,
        _$UserOrderItemsFetchRequestedImpl>
    implements _$$UserOrderItemsFetchRequestedImplCopyWith<$Res> {
  __$$UserOrderItemsFetchRequestedImplCopyWithImpl(
      _$UserOrderItemsFetchRequestedImpl _value,
      $Res Function(_$UserOrderItemsFetchRequestedImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserOrdersEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? orderId = null,
  }) {
    return _then(_$UserOrderItemsFetchRequestedImpl(
      orderId: null == orderId
          ? _value.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$UserOrderItemsFetchRequestedImpl
    implements UserOrderItemsFetchRequested {
  const _$UserOrderItemsFetchRequestedImpl({required this.orderId});

  @override
  final String orderId;

  @override
  String toString() {
    return 'UserOrdersEvent.orderItemsFetchRequested(orderId: $orderId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserOrderItemsFetchRequestedImpl &&
            (identical(other.orderId, orderId) || other.orderId == orderId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, orderId);

  /// Create a copy of UserOrdersEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserOrderItemsFetchRequestedImplCopyWith<
          _$UserOrderItemsFetchRequestedImpl>
      get copyWith => __$$UserOrderItemsFetchRequestedImplCopyWithImpl<
          _$UserOrderItemsFetchRequestedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int? page, int? limit) fetchRequested,
    required TResult Function() loadMoreRequested,
    required TResult Function(int? limit) refreshRequested,
    required TResult Function(String orderId) orderItemsFetchRequested,
  }) {
    return orderItemsFetchRequested(orderId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int? page, int? limit)? fetchRequested,
    TResult? Function()? loadMoreRequested,
    TResult? Function(int? limit)? refreshRequested,
    TResult? Function(String orderId)? orderItemsFetchRequested,
  }) {
    return orderItemsFetchRequested?.call(orderId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int? page, int? limit)? fetchRequested,
    TResult Function()? loadMoreRequested,
    TResult Function(int? limit)? refreshRequested,
    TResult Function(String orderId)? orderItemsFetchRequested,
    required TResult orElse(),
  }) {
    if (orderItemsFetchRequested != null) {
      return orderItemsFetchRequested(orderId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(UserOrdersFetchRequested value) fetchRequested,
    required TResult Function(UserOrdersLoadMoreRequested value)
        loadMoreRequested,
    required TResult Function(UserOrdersRefreshRequested value)
        refreshRequested,
    required TResult Function(UserOrderItemsFetchRequested value)
        orderItemsFetchRequested,
  }) {
    return orderItemsFetchRequested(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(UserOrdersFetchRequested value)? fetchRequested,
    TResult? Function(UserOrdersLoadMoreRequested value)? loadMoreRequested,
    TResult? Function(UserOrdersRefreshRequested value)? refreshRequested,
    TResult? Function(UserOrderItemsFetchRequested value)?
        orderItemsFetchRequested,
  }) {
    return orderItemsFetchRequested?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(UserOrdersFetchRequested value)? fetchRequested,
    TResult Function(UserOrdersLoadMoreRequested value)? loadMoreRequested,
    TResult Function(UserOrdersRefreshRequested value)? refreshRequested,
    TResult Function(UserOrderItemsFetchRequested value)?
        orderItemsFetchRequested,
    required TResult orElse(),
  }) {
    if (orderItemsFetchRequested != null) {
      return orderItemsFetchRequested(this);
    }
    return orElse();
  }
}

abstract class UserOrderItemsFetchRequested implements UserOrdersEvent {
  const factory UserOrderItemsFetchRequested({required final String orderId}) =
      _$UserOrderItemsFetchRequestedImpl;

  String get orderId;

  /// Create a copy of UserOrdersEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserOrderItemsFetchRequestedImplCopyWith<
          _$UserOrderItemsFetchRequestedImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$UserOrdersState {
  List<UserOrder> get orders => throw _privateConstructorUsedError;
  bool get isLoading => throw _privateConstructorUsedError;
  bool get isLoadingMore => throw _privateConstructorUsedError;
  bool get hasError => throw _privateConstructorUsedError;
  String get errorMessage => throw _privateConstructorUsedError;
  UserOrdersPagination? get pagination => throw _privateConstructorUsedError;
  int get currentPage => throw _privateConstructorUsedError;
  int get pageSize => throw _privateConstructorUsedError;
  bool get hasReachedMax => throw _privateConstructorUsedError;

  /// Create a copy of UserOrdersState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserOrdersStateCopyWith<UserOrdersState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserOrdersStateCopyWith<$Res> {
  factory $UserOrdersStateCopyWith(
          UserOrdersState value, $Res Function(UserOrdersState) then) =
      _$UserOrdersStateCopyWithImpl<$Res, UserOrdersState>;
  @useResult
  $Res call(
      {List<UserOrder> orders,
      bool isLoading,
      bool isLoadingMore,
      bool hasError,
      String errorMessage,
      UserOrdersPagination? pagination,
      int currentPage,
      int pageSize,
      bool hasReachedMax});

  $UserOrdersPaginationCopyWith<$Res>? get pagination;
}

/// @nodoc
class _$UserOrdersStateCopyWithImpl<$Res, $Val extends UserOrdersState>
    implements $UserOrdersStateCopyWith<$Res> {
  _$UserOrdersStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserOrdersState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? orders = null,
    Object? isLoading = null,
    Object? isLoadingMore = null,
    Object? hasError = null,
    Object? errorMessage = null,
    Object? pagination = freezed,
    Object? currentPage = null,
    Object? pageSize = null,
    Object? hasReachedMax = null,
  }) {
    return _then(_value.copyWith(
      orders: null == orders
          ? _value.orders
          : orders // ignore: cast_nullable_to_non_nullable
              as List<UserOrder>,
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
      pagination: freezed == pagination
          ? _value.pagination
          : pagination // ignore: cast_nullable_to_non_nullable
              as UserOrdersPagination?,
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

  /// Create a copy of UserOrdersState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserOrdersPaginationCopyWith<$Res>? get pagination {
    if (_value.pagination == null) {
      return null;
    }

    return $UserOrdersPaginationCopyWith<$Res>(_value.pagination!, (value) {
      return _then(_value.copyWith(pagination: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$UserOrdersStateImplCopyWith<$Res>
    implements $UserOrdersStateCopyWith<$Res> {
  factory _$$UserOrdersStateImplCopyWith(_$UserOrdersStateImpl value,
          $Res Function(_$UserOrdersStateImpl) then) =
      __$$UserOrdersStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<UserOrder> orders,
      bool isLoading,
      bool isLoadingMore,
      bool hasError,
      String errorMessage,
      UserOrdersPagination? pagination,
      int currentPage,
      int pageSize,
      bool hasReachedMax});

  @override
  $UserOrdersPaginationCopyWith<$Res>? get pagination;
}

/// @nodoc
class __$$UserOrdersStateImplCopyWithImpl<$Res>
    extends _$UserOrdersStateCopyWithImpl<$Res, _$UserOrdersStateImpl>
    implements _$$UserOrdersStateImplCopyWith<$Res> {
  __$$UserOrdersStateImplCopyWithImpl(
      _$UserOrdersStateImpl _value, $Res Function(_$UserOrdersStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserOrdersState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? orders = null,
    Object? isLoading = null,
    Object? isLoadingMore = null,
    Object? hasError = null,
    Object? errorMessage = null,
    Object? pagination = freezed,
    Object? currentPage = null,
    Object? pageSize = null,
    Object? hasReachedMax = null,
  }) {
    return _then(_$UserOrdersStateImpl(
      orders: null == orders
          ? _value._orders
          : orders // ignore: cast_nullable_to_non_nullable
              as List<UserOrder>,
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
      pagination: freezed == pagination
          ? _value.pagination
          : pagination // ignore: cast_nullable_to_non_nullable
              as UserOrdersPagination?,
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

class _$UserOrdersStateImpl implements _UserOrdersState {
  const _$UserOrdersStateImpl(
      {final List<UserOrder> orders = const <UserOrder>[],
      this.isLoading = false,
      this.isLoadingMore = false,
      this.hasError = false,
      this.errorMessage = '',
      this.pagination,
      this.currentPage = 1,
      this.pageSize = 5,
      this.hasReachedMax = false})
      : _orders = orders;

  final List<UserOrder> _orders;
  @override
  @JsonKey()
  List<UserOrder> get orders {
    if (_orders is EqualUnmodifiableListView) return _orders;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_orders);
  }

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isLoadingMore;
  @override
  @JsonKey()
  final bool hasError;
  @override
  @JsonKey()
  final String errorMessage;
  @override
  final UserOrdersPagination? pagination;
  @override
  @JsonKey()
  final int currentPage;
  @override
  @JsonKey()
  final int pageSize;
  @override
  @JsonKey()
  final bool hasReachedMax;

  @override
  String toString() {
    return 'UserOrdersState(orders: $orders, isLoading: $isLoading, isLoadingMore: $isLoadingMore, hasError: $hasError, errorMessage: $errorMessage, pagination: $pagination, currentPage: $currentPage, pageSize: $pageSize, hasReachedMax: $hasReachedMax)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserOrdersStateImpl &&
            const DeepCollectionEquality().equals(other._orders, _orders) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isLoadingMore, isLoadingMore) ||
                other.isLoadingMore == isLoadingMore) &&
            (identical(other.hasError, hasError) ||
                other.hasError == hasError) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.pagination, pagination) ||
                other.pagination == pagination) &&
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
      const DeepCollectionEquality().hash(_orders),
      isLoading,
      isLoadingMore,
      hasError,
      errorMessage,
      pagination,
      currentPage,
      pageSize,
      hasReachedMax);

  /// Create a copy of UserOrdersState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserOrdersStateImplCopyWith<_$UserOrdersStateImpl> get copyWith =>
      __$$UserOrdersStateImplCopyWithImpl<_$UserOrdersStateImpl>(
          this, _$identity);
}

abstract class _UserOrdersState implements UserOrdersState {
  const factory _UserOrdersState(
      {final List<UserOrder> orders,
      final bool isLoading,
      final bool isLoadingMore,
      final bool hasError,
      final String errorMessage,
      final UserOrdersPagination? pagination,
      final int currentPage,
      final int pageSize,
      final bool hasReachedMax}) = _$UserOrdersStateImpl;

  @override
  List<UserOrder> get orders;
  @override
  bool get isLoading;
  @override
  bool get isLoadingMore;
  @override
  bool get hasError;
  @override
  String get errorMessage;
  @override
  UserOrdersPagination? get pagination;
  @override
  int get currentPage;
  @override
  int get pageSize;
  @override
  bool get hasReachedMax;

  /// Create a copy of UserOrdersState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserOrdersStateImplCopyWith<_$UserOrdersStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
