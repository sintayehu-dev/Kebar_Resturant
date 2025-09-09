// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$OrderEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String orderId, String? tableId,
            double? orderTotal, Map<String, dynamic>? extra)
        createOrderRequested,
    required TResult Function() resetOrderState,
    required TResult Function(
            String orderItemId, String orderId, String foodId, int quantity)
        addOrderItemRequested,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String orderId, String? tableId, double? orderTotal,
            Map<String, dynamic>? extra)?
        createOrderRequested,
    TResult? Function()? resetOrderState,
    TResult? Function(
            String orderItemId, String orderId, String foodId, int quantity)?
        addOrderItemRequested,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String orderId, String? tableId, double? orderTotal,
            Map<String, dynamic>? extra)?
        createOrderRequested,
    TResult Function()? resetOrderState,
    TResult Function(
            String orderItemId, String orderId, String foodId, int quantity)?
        addOrderItemRequested,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(CreateOrderRequested value) createOrderRequested,
    required TResult Function(ResetOrderState value) resetOrderState,
    required TResult Function(AddOrderItemRequested value)
        addOrderItemRequested,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(CreateOrderRequested value)? createOrderRequested,
    TResult? Function(ResetOrderState value)? resetOrderState,
    TResult? Function(AddOrderItemRequested value)? addOrderItemRequested,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(CreateOrderRequested value)? createOrderRequested,
    TResult Function(ResetOrderState value)? resetOrderState,
    TResult Function(AddOrderItemRequested value)? addOrderItemRequested,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OrderEventCopyWith<$Res> {
  factory $OrderEventCopyWith(
          OrderEvent value, $Res Function(OrderEvent) then) =
      _$OrderEventCopyWithImpl<$Res, OrderEvent>;
}

/// @nodoc
class _$OrderEventCopyWithImpl<$Res, $Val extends OrderEvent>
    implements $OrderEventCopyWith<$Res> {
  _$OrderEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of OrderEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$CreateOrderRequestedImplCopyWith<$Res> {
  factory _$$CreateOrderRequestedImplCopyWith(_$CreateOrderRequestedImpl value,
          $Res Function(_$CreateOrderRequestedImpl) then) =
      __$$CreateOrderRequestedImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {String orderId,
      String? tableId,
      double? orderTotal,
      Map<String, dynamic>? extra});
}

/// @nodoc
class __$$CreateOrderRequestedImplCopyWithImpl<$Res>
    extends _$OrderEventCopyWithImpl<$Res, _$CreateOrderRequestedImpl>
    implements _$$CreateOrderRequestedImplCopyWith<$Res> {
  __$$CreateOrderRequestedImplCopyWithImpl(_$CreateOrderRequestedImpl _value,
      $Res Function(_$CreateOrderRequestedImpl) _then)
      : super(_value, _then);

  /// Create a copy of OrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? orderId = null,
    Object? tableId = freezed,
    Object? orderTotal = freezed,
    Object? extra = freezed,
  }) {
    return _then(_$CreateOrderRequestedImpl(
      orderId: null == orderId
          ? _value.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as String,
      tableId: freezed == tableId
          ? _value.tableId
          : tableId // ignore: cast_nullable_to_non_nullable
              as String?,
      orderTotal: freezed == orderTotal
          ? _value.orderTotal
          : orderTotal // ignore: cast_nullable_to_non_nullable
              as double?,
      extra: freezed == extra
          ? _value._extra
          : extra // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ));
  }
}

/// @nodoc

class _$CreateOrderRequestedImpl implements CreateOrderRequested {
  const _$CreateOrderRequestedImpl(
      {required this.orderId,
      this.tableId,
      this.orderTotal,
      final Map<String, dynamic>? extra})
      : _extra = extra;

  @override
  final String orderId;
  @override
  final String? tableId;
  @override
  final double? orderTotal;
  final Map<String, dynamic>? _extra;
  @override
  Map<String, dynamic>? get extra {
    final value = _extra;
    if (value == null) return null;
    if (_extra is EqualUnmodifiableMapView) return _extra;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString() {
    return 'OrderEvent.createOrderRequested(orderId: $orderId, tableId: $tableId, orderTotal: $orderTotal, extra: $extra)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateOrderRequestedImpl &&
            (identical(other.orderId, orderId) || other.orderId == orderId) &&
            (identical(other.tableId, tableId) || other.tableId == tableId) &&
            (identical(other.orderTotal, orderTotal) ||
                other.orderTotal == orderTotal) &&
            const DeepCollectionEquality().equals(other._extra, _extra));
  }

  @override
  int get hashCode => Object.hash(runtimeType, orderId, tableId, orderTotal,
      const DeepCollectionEquality().hash(_extra));

  /// Create a copy of OrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CreateOrderRequestedImplCopyWith<_$CreateOrderRequestedImpl>
      get copyWith =>
          __$$CreateOrderRequestedImplCopyWithImpl<_$CreateOrderRequestedImpl>(
              this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String orderId, String? tableId,
            double? orderTotal, Map<String, dynamic>? extra)
        createOrderRequested,
    required TResult Function() resetOrderState,
    required TResult Function(
            String orderItemId, String orderId, String foodId, int quantity)
        addOrderItemRequested,
  }) {
    return createOrderRequested(orderId, tableId, orderTotal, extra);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String orderId, String? tableId, double? orderTotal,
            Map<String, dynamic>? extra)?
        createOrderRequested,
    TResult? Function()? resetOrderState,
    TResult? Function(
            String orderItemId, String orderId, String foodId, int quantity)?
        addOrderItemRequested,
  }) {
    return createOrderRequested?.call(orderId, tableId, orderTotal, extra);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String orderId, String? tableId, double? orderTotal,
            Map<String, dynamic>? extra)?
        createOrderRequested,
    TResult Function()? resetOrderState,
    TResult Function(
            String orderItemId, String orderId, String foodId, int quantity)?
        addOrderItemRequested,
    required TResult orElse(),
  }) {
    if (createOrderRequested != null) {
      return createOrderRequested(orderId, tableId, orderTotal, extra);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(CreateOrderRequested value) createOrderRequested,
    required TResult Function(ResetOrderState value) resetOrderState,
    required TResult Function(AddOrderItemRequested value)
        addOrderItemRequested,
  }) {
    return createOrderRequested(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(CreateOrderRequested value)? createOrderRequested,
    TResult? Function(ResetOrderState value)? resetOrderState,
    TResult? Function(AddOrderItemRequested value)? addOrderItemRequested,
  }) {
    return createOrderRequested?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(CreateOrderRequested value)? createOrderRequested,
    TResult Function(ResetOrderState value)? resetOrderState,
    TResult Function(AddOrderItemRequested value)? addOrderItemRequested,
    required TResult orElse(),
  }) {
    if (createOrderRequested != null) {
      return createOrderRequested(this);
    }
    return orElse();
  }
}

abstract class CreateOrderRequested implements OrderEvent {
  const factory CreateOrderRequested(
      {required final String orderId,
      final String? tableId,
      final double? orderTotal,
      final Map<String, dynamic>? extra}) = _$CreateOrderRequestedImpl;

  String get orderId;
  String? get tableId;
  double? get orderTotal;
  Map<String, dynamic>? get extra;

  /// Create a copy of OrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CreateOrderRequestedImplCopyWith<_$CreateOrderRequestedImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ResetOrderStateImplCopyWith<$Res> {
  factory _$$ResetOrderStateImplCopyWith(_$ResetOrderStateImpl value,
          $Res Function(_$ResetOrderStateImpl) then) =
      __$$ResetOrderStateImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ResetOrderStateImplCopyWithImpl<$Res>
    extends _$OrderEventCopyWithImpl<$Res, _$ResetOrderStateImpl>
    implements _$$ResetOrderStateImplCopyWith<$Res> {
  __$$ResetOrderStateImplCopyWithImpl(
      _$ResetOrderStateImpl _value, $Res Function(_$ResetOrderStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of OrderEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ResetOrderStateImpl implements ResetOrderState {
  const _$ResetOrderStateImpl();

  @override
  String toString() {
    return 'OrderEvent.resetOrderState()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ResetOrderStateImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String orderId, String? tableId,
            double? orderTotal, Map<String, dynamic>? extra)
        createOrderRequested,
    required TResult Function() resetOrderState,
    required TResult Function(
            String orderItemId, String orderId, String foodId, int quantity)
        addOrderItemRequested,
  }) {
    return resetOrderState();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String orderId, String? tableId, double? orderTotal,
            Map<String, dynamic>? extra)?
        createOrderRequested,
    TResult? Function()? resetOrderState,
    TResult? Function(
            String orderItemId, String orderId, String foodId, int quantity)?
        addOrderItemRequested,
  }) {
    return resetOrderState?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String orderId, String? tableId, double? orderTotal,
            Map<String, dynamic>? extra)?
        createOrderRequested,
    TResult Function()? resetOrderState,
    TResult Function(
            String orderItemId, String orderId, String foodId, int quantity)?
        addOrderItemRequested,
    required TResult orElse(),
  }) {
    if (resetOrderState != null) {
      return resetOrderState();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(CreateOrderRequested value) createOrderRequested,
    required TResult Function(ResetOrderState value) resetOrderState,
    required TResult Function(AddOrderItemRequested value)
        addOrderItemRequested,
  }) {
    return resetOrderState(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(CreateOrderRequested value)? createOrderRequested,
    TResult? Function(ResetOrderState value)? resetOrderState,
    TResult? Function(AddOrderItemRequested value)? addOrderItemRequested,
  }) {
    return resetOrderState?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(CreateOrderRequested value)? createOrderRequested,
    TResult Function(ResetOrderState value)? resetOrderState,
    TResult Function(AddOrderItemRequested value)? addOrderItemRequested,
    required TResult orElse(),
  }) {
    if (resetOrderState != null) {
      return resetOrderState(this);
    }
    return orElse();
  }
}

abstract class ResetOrderState implements OrderEvent {
  const factory ResetOrderState() = _$ResetOrderStateImpl;
}

/// @nodoc
abstract class _$$AddOrderItemRequestedImplCopyWith<$Res> {
  factory _$$AddOrderItemRequestedImplCopyWith(
          _$AddOrderItemRequestedImpl value,
          $Res Function(_$AddOrderItemRequestedImpl) then) =
      __$$AddOrderItemRequestedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String orderItemId, String orderId, String foodId, int quantity});
}

/// @nodoc
class __$$AddOrderItemRequestedImplCopyWithImpl<$Res>
    extends _$OrderEventCopyWithImpl<$Res, _$AddOrderItemRequestedImpl>
    implements _$$AddOrderItemRequestedImplCopyWith<$Res> {
  __$$AddOrderItemRequestedImplCopyWithImpl(_$AddOrderItemRequestedImpl _value,
      $Res Function(_$AddOrderItemRequestedImpl) _then)
      : super(_value, _then);

  /// Create a copy of OrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? orderItemId = null,
    Object? orderId = null,
    Object? foodId = null,
    Object? quantity = null,
  }) {
    return _then(_$AddOrderItemRequestedImpl(
      orderItemId: null == orderItemId
          ? _value.orderItemId
          : orderItemId // ignore: cast_nullable_to_non_nullable
              as String,
      orderId: null == orderId
          ? _value.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as String,
      foodId: null == foodId
          ? _value.foodId
          : foodId // ignore: cast_nullable_to_non_nullable
              as String,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$AddOrderItemRequestedImpl implements AddOrderItemRequested {
  const _$AddOrderItemRequestedImpl(
      {required this.orderItemId,
      required this.orderId,
      required this.foodId,
      required this.quantity});

  @override
  final String orderItemId;
  @override
  final String orderId;
  @override
  final String foodId;
  @override
  final int quantity;

  @override
  String toString() {
    return 'OrderEvent.addOrderItemRequested(orderItemId: $orderItemId, orderId: $orderId, foodId: $foodId, quantity: $quantity)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AddOrderItemRequestedImpl &&
            (identical(other.orderItemId, orderItemId) ||
                other.orderItemId == orderItemId) &&
            (identical(other.orderId, orderId) || other.orderId == orderId) &&
            (identical(other.foodId, foodId) || other.foodId == foodId) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, orderItemId, orderId, foodId, quantity);

  /// Create a copy of OrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AddOrderItemRequestedImplCopyWith<_$AddOrderItemRequestedImpl>
      get copyWith => __$$AddOrderItemRequestedImplCopyWithImpl<
          _$AddOrderItemRequestedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String orderId, String? tableId,
            double? orderTotal, Map<String, dynamic>? extra)
        createOrderRequested,
    required TResult Function() resetOrderState,
    required TResult Function(
            String orderItemId, String orderId, String foodId, int quantity)
        addOrderItemRequested,
  }) {
    return addOrderItemRequested(orderItemId, orderId, foodId, quantity);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String orderId, String? tableId, double? orderTotal,
            Map<String, dynamic>? extra)?
        createOrderRequested,
    TResult? Function()? resetOrderState,
    TResult? Function(
            String orderItemId, String orderId, String foodId, int quantity)?
        addOrderItemRequested,
  }) {
    return addOrderItemRequested?.call(orderItemId, orderId, foodId, quantity);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String orderId, String? tableId, double? orderTotal,
            Map<String, dynamic>? extra)?
        createOrderRequested,
    TResult Function()? resetOrderState,
    TResult Function(
            String orderItemId, String orderId, String foodId, int quantity)?
        addOrderItemRequested,
    required TResult orElse(),
  }) {
    if (addOrderItemRequested != null) {
      return addOrderItemRequested(orderItemId, orderId, foodId, quantity);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(CreateOrderRequested value) createOrderRequested,
    required TResult Function(ResetOrderState value) resetOrderState,
    required TResult Function(AddOrderItemRequested value)
        addOrderItemRequested,
  }) {
    return addOrderItemRequested(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(CreateOrderRequested value)? createOrderRequested,
    TResult? Function(ResetOrderState value)? resetOrderState,
    TResult? Function(AddOrderItemRequested value)? addOrderItemRequested,
  }) {
    return addOrderItemRequested?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(CreateOrderRequested value)? createOrderRequested,
    TResult Function(ResetOrderState value)? resetOrderState,
    TResult Function(AddOrderItemRequested value)? addOrderItemRequested,
    required TResult orElse(),
  }) {
    if (addOrderItemRequested != null) {
      return addOrderItemRequested(this);
    }
    return orElse();
  }
}

abstract class AddOrderItemRequested implements OrderEvent {
  const factory AddOrderItemRequested(
      {required final String orderItemId,
      required final String orderId,
      required final String foodId,
      required final int quantity}) = _$AddOrderItemRequestedImpl;

  String get orderItemId;
  String get orderId;
  String get foodId;
  int get quantity;

  /// Create a copy of OrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AddOrderItemRequestedImplCopyWith<_$AddOrderItemRequestedImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$OrderState {
  bool get isSubmitting => throw _privateConstructorUsedError;
  bool get hasError => throw _privateConstructorUsedError;
  String get errorMessage => throw _privateConstructorUsedError;
  ApiOrder? get createdOrder => throw _privateConstructorUsedError;
  String? get lastCreatedOrderId =>
      throw _privateConstructorUsedError; // track item-addition lifecycle
  bool get isAddingItem => throw _privateConstructorUsedError;
  bool get addItemHasError => throw _privateConstructorUsedError;
  String get addItemErrorMessage => throw _privateConstructorUsedError;

  /// Create a copy of OrderState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $OrderStateCopyWith<OrderState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OrderStateCopyWith<$Res> {
  factory $OrderStateCopyWith(
          OrderState value, $Res Function(OrderState) then) =
      _$OrderStateCopyWithImpl<$Res, OrderState>;
  @useResult
  $Res call(
      {bool isSubmitting,
      bool hasError,
      String errorMessage,
      ApiOrder? createdOrder,
      String? lastCreatedOrderId,
      bool isAddingItem,
      bool addItemHasError,
      String addItemErrorMessage});

  $ApiOrderCopyWith<$Res>? get createdOrder;
}

/// @nodoc
class _$OrderStateCopyWithImpl<$Res, $Val extends OrderState>
    implements $OrderStateCopyWith<$Res> {
  _$OrderStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of OrderState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isSubmitting = null,
    Object? hasError = null,
    Object? errorMessage = null,
    Object? createdOrder = freezed,
    Object? lastCreatedOrderId = freezed,
    Object? isAddingItem = null,
    Object? addItemHasError = null,
    Object? addItemErrorMessage = null,
  }) {
    return _then(_value.copyWith(
      isSubmitting: null == isSubmitting
          ? _value.isSubmitting
          : isSubmitting // ignore: cast_nullable_to_non_nullable
              as bool,
      hasError: null == hasError
          ? _value.hasError
          : hasError // ignore: cast_nullable_to_non_nullable
              as bool,
      errorMessage: null == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String,
      createdOrder: freezed == createdOrder
          ? _value.createdOrder
          : createdOrder // ignore: cast_nullable_to_non_nullable
              as ApiOrder?,
      lastCreatedOrderId: freezed == lastCreatedOrderId
          ? _value.lastCreatedOrderId
          : lastCreatedOrderId // ignore: cast_nullable_to_non_nullable
              as String?,
      isAddingItem: null == isAddingItem
          ? _value.isAddingItem
          : isAddingItem // ignore: cast_nullable_to_non_nullable
              as bool,
      addItemHasError: null == addItemHasError
          ? _value.addItemHasError
          : addItemHasError // ignore: cast_nullable_to_non_nullable
              as bool,
      addItemErrorMessage: null == addItemErrorMessage
          ? _value.addItemErrorMessage
          : addItemErrorMessage // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }

  /// Create a copy of OrderState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ApiOrderCopyWith<$Res>? get createdOrder {
    if (_value.createdOrder == null) {
      return null;
    }

    return $ApiOrderCopyWith<$Res>(_value.createdOrder!, (value) {
      return _then(_value.copyWith(createdOrder: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$OrderStateImplCopyWith<$Res>
    implements $OrderStateCopyWith<$Res> {
  factory _$$OrderStateImplCopyWith(
          _$OrderStateImpl value, $Res Function(_$OrderStateImpl) then) =
      __$$OrderStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isSubmitting,
      bool hasError,
      String errorMessage,
      ApiOrder? createdOrder,
      String? lastCreatedOrderId,
      bool isAddingItem,
      bool addItemHasError,
      String addItemErrorMessage});

  @override
  $ApiOrderCopyWith<$Res>? get createdOrder;
}

/// @nodoc
class __$$OrderStateImplCopyWithImpl<$Res>
    extends _$OrderStateCopyWithImpl<$Res, _$OrderStateImpl>
    implements _$$OrderStateImplCopyWith<$Res> {
  __$$OrderStateImplCopyWithImpl(
      _$OrderStateImpl _value, $Res Function(_$OrderStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of OrderState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isSubmitting = null,
    Object? hasError = null,
    Object? errorMessage = null,
    Object? createdOrder = freezed,
    Object? lastCreatedOrderId = freezed,
    Object? isAddingItem = null,
    Object? addItemHasError = null,
    Object? addItemErrorMessage = null,
  }) {
    return _then(_$OrderStateImpl(
      isSubmitting: null == isSubmitting
          ? _value.isSubmitting
          : isSubmitting // ignore: cast_nullable_to_non_nullable
              as bool,
      hasError: null == hasError
          ? _value.hasError
          : hasError // ignore: cast_nullable_to_non_nullable
              as bool,
      errorMessage: null == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String,
      createdOrder: freezed == createdOrder
          ? _value.createdOrder
          : createdOrder // ignore: cast_nullable_to_non_nullable
              as ApiOrder?,
      lastCreatedOrderId: freezed == lastCreatedOrderId
          ? _value.lastCreatedOrderId
          : lastCreatedOrderId // ignore: cast_nullable_to_non_nullable
              as String?,
      isAddingItem: null == isAddingItem
          ? _value.isAddingItem
          : isAddingItem // ignore: cast_nullable_to_non_nullable
              as bool,
      addItemHasError: null == addItemHasError
          ? _value.addItemHasError
          : addItemHasError // ignore: cast_nullable_to_non_nullable
              as bool,
      addItemErrorMessage: null == addItemErrorMessage
          ? _value.addItemErrorMessage
          : addItemErrorMessage // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$OrderStateImpl implements _OrderState {
  const _$OrderStateImpl(
      {this.isSubmitting = false,
      this.hasError = false,
      this.errorMessage = '',
      this.createdOrder,
      this.lastCreatedOrderId,
      this.isAddingItem = false,
      this.addItemHasError = false,
      this.addItemErrorMessage = ''});

  @override
  @JsonKey()
  final bool isSubmitting;
  @override
  @JsonKey()
  final bool hasError;
  @override
  @JsonKey()
  final String errorMessage;
  @override
  final ApiOrder? createdOrder;
  @override
  final String? lastCreatedOrderId;
// track item-addition lifecycle
  @override
  @JsonKey()
  final bool isAddingItem;
  @override
  @JsonKey()
  final bool addItemHasError;
  @override
  @JsonKey()
  final String addItemErrorMessage;

  @override
  String toString() {
    return 'OrderState(isSubmitting: $isSubmitting, hasError: $hasError, errorMessage: $errorMessage, createdOrder: $createdOrder, lastCreatedOrderId: $lastCreatedOrderId, isAddingItem: $isAddingItem, addItemHasError: $addItemHasError, addItemErrorMessage: $addItemErrorMessage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OrderStateImpl &&
            (identical(other.isSubmitting, isSubmitting) ||
                other.isSubmitting == isSubmitting) &&
            (identical(other.hasError, hasError) ||
                other.hasError == hasError) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.createdOrder, createdOrder) ||
                other.createdOrder == createdOrder) &&
            (identical(other.lastCreatedOrderId, lastCreatedOrderId) ||
                other.lastCreatedOrderId == lastCreatedOrderId) &&
            (identical(other.isAddingItem, isAddingItem) ||
                other.isAddingItem == isAddingItem) &&
            (identical(other.addItemHasError, addItemHasError) ||
                other.addItemHasError == addItemHasError) &&
            (identical(other.addItemErrorMessage, addItemErrorMessage) ||
                other.addItemErrorMessage == addItemErrorMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      isSubmitting,
      hasError,
      errorMessage,
      createdOrder,
      lastCreatedOrderId,
      isAddingItem,
      addItemHasError,
      addItemErrorMessage);

  /// Create a copy of OrderState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OrderStateImplCopyWith<_$OrderStateImpl> get copyWith =>
      __$$OrderStateImplCopyWithImpl<_$OrderStateImpl>(this, _$identity);
}

abstract class _OrderState implements OrderState {
  const factory _OrderState(
      {final bool isSubmitting,
      final bool hasError,
      final String errorMessage,
      final ApiOrder? createdOrder,
      final String? lastCreatedOrderId,
      final bool isAddingItem,
      final bool addItemHasError,
      final String addItemErrorMessage}) = _$OrderStateImpl;

  @override
  bool get isSubmitting;
  @override
  bool get hasError;
  @override
  String get errorMessage;
  @override
  ApiOrder? get createdOrder;
  @override
  String? get lastCreatedOrderId; // track item-addition lifecycle
  @override
  bool get isAddingItem;
  @override
  bool get addItemHasError;
  @override
  String get addItemErrorMessage;

  /// Create a copy of OrderState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OrderStateImplCopyWith<_$OrderStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
