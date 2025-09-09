// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ApiOrder _$ApiOrderFromJson(Map<String, dynamic> json) {
  return _ApiOrder.fromJson(json);
}

/// @nodoc
mixin _$ApiOrder {
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'order_id')
  String get orderId => throw _privateConstructorUsedError;
  @JsonKey(name: 'order_date')
  DateTime? get orderDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'order_status')
  String? get orderStatus => throw _privateConstructorUsedError;
  @JsonKey(name: 'order_total')
  double get orderTotal => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_id')
  String? get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'table_id')
  String? get tableId =>
      throw _privateConstructorUsedError; // Optional inline items if backend embeds them
  @JsonKey(name: 'order_items')
  List<ApiOrderItem>? get orderItems => throw _privateConstructorUsedError;

  /// Serializes this ApiOrder to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ApiOrder
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ApiOrderCopyWith<ApiOrder> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ApiOrderCopyWith<$Res> {
  factory $ApiOrderCopyWith(ApiOrder value, $Res Function(ApiOrder) then) =
      _$ApiOrderCopyWithImpl<$Res, ApiOrder>;
  @useResult
  $Res call(
      {int id,
      @JsonKey(name: 'order_id') String orderId,
      @JsonKey(name: 'order_date') DateTime? orderDate,
      @JsonKey(name: 'order_status') String? orderStatus,
      @JsonKey(name: 'order_total') double orderTotal,
      @JsonKey(name: 'created_at') DateTime? createdAt,
      @JsonKey(name: 'updated_at') DateTime? updatedAt,
      @JsonKey(name: 'user_id') String? userId,
      @JsonKey(name: 'table_id') String? tableId,
      @JsonKey(name: 'order_items') List<ApiOrderItem>? orderItems});
}

/// @nodoc
class _$ApiOrderCopyWithImpl<$Res, $Val extends ApiOrder>
    implements $ApiOrderCopyWith<$Res> {
  _$ApiOrderCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ApiOrder
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? orderId = null,
    Object? orderDate = freezed,
    Object? orderStatus = freezed,
    Object? orderTotal = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? userId = freezed,
    Object? tableId = freezed,
    Object? orderItems = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      orderId: null == orderId
          ? _value.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as String,
      orderDate: freezed == orderDate
          ? _value.orderDate
          : orderDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      orderStatus: freezed == orderStatus
          ? _value.orderStatus
          : orderStatus // ignore: cast_nullable_to_non_nullable
              as String?,
      orderTotal: null == orderTotal
          ? _value.orderTotal
          : orderTotal // ignore: cast_nullable_to_non_nullable
              as double,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      tableId: freezed == tableId
          ? _value.tableId
          : tableId // ignore: cast_nullable_to_non_nullable
              as String?,
      orderItems: freezed == orderItems
          ? _value.orderItems
          : orderItems // ignore: cast_nullable_to_non_nullable
              as List<ApiOrderItem>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ApiOrderImplCopyWith<$Res>
    implements $ApiOrderCopyWith<$Res> {
  factory _$$ApiOrderImplCopyWith(
          _$ApiOrderImpl value, $Res Function(_$ApiOrderImpl) then) =
      __$$ApiOrderImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      @JsonKey(name: 'order_id') String orderId,
      @JsonKey(name: 'order_date') DateTime? orderDate,
      @JsonKey(name: 'order_status') String? orderStatus,
      @JsonKey(name: 'order_total') double orderTotal,
      @JsonKey(name: 'created_at') DateTime? createdAt,
      @JsonKey(name: 'updated_at') DateTime? updatedAt,
      @JsonKey(name: 'user_id') String? userId,
      @JsonKey(name: 'table_id') String? tableId,
      @JsonKey(name: 'order_items') List<ApiOrderItem>? orderItems});
}

/// @nodoc
class __$$ApiOrderImplCopyWithImpl<$Res>
    extends _$ApiOrderCopyWithImpl<$Res, _$ApiOrderImpl>
    implements _$$ApiOrderImplCopyWith<$Res> {
  __$$ApiOrderImplCopyWithImpl(
      _$ApiOrderImpl _value, $Res Function(_$ApiOrderImpl) _then)
      : super(_value, _then);

  /// Create a copy of ApiOrder
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? orderId = null,
    Object? orderDate = freezed,
    Object? orderStatus = freezed,
    Object? orderTotal = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? userId = freezed,
    Object? tableId = freezed,
    Object? orderItems = freezed,
  }) {
    return _then(_$ApiOrderImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      orderId: null == orderId
          ? _value.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as String,
      orderDate: freezed == orderDate
          ? _value.orderDate
          : orderDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      orderStatus: freezed == orderStatus
          ? _value.orderStatus
          : orderStatus // ignore: cast_nullable_to_non_nullable
              as String?,
      orderTotal: null == orderTotal
          ? _value.orderTotal
          : orderTotal // ignore: cast_nullable_to_non_nullable
              as double,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      tableId: freezed == tableId
          ? _value.tableId
          : tableId // ignore: cast_nullable_to_non_nullable
              as String?,
      orderItems: freezed == orderItems
          ? _value._orderItems
          : orderItems // ignore: cast_nullable_to_non_nullable
              as List<ApiOrderItem>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ApiOrderImpl extends _ApiOrder {
  const _$ApiOrderImpl(
      {required this.id,
      @JsonKey(name: 'order_id') required this.orderId,
      @JsonKey(name: 'order_date') this.orderDate,
      @JsonKey(name: 'order_status') this.orderStatus,
      @JsonKey(name: 'order_total') required this.orderTotal,
      @JsonKey(name: 'created_at') this.createdAt,
      @JsonKey(name: 'updated_at') this.updatedAt,
      @JsonKey(name: 'user_id') this.userId,
      @JsonKey(name: 'table_id') this.tableId,
      @JsonKey(name: 'order_items') final List<ApiOrderItem>? orderItems})
      : _orderItems = orderItems,
        super._();

  factory _$ApiOrderImpl.fromJson(Map<String, dynamic> json) =>
      _$$ApiOrderImplFromJson(json);

  @override
  final int id;
  @override
  @JsonKey(name: 'order_id')
  final String orderId;
  @override
  @JsonKey(name: 'order_date')
  final DateTime? orderDate;
  @override
  @JsonKey(name: 'order_status')
  final String? orderStatus;
  @override
  @JsonKey(name: 'order_total')
  final double orderTotal;
  @override
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;
  @override
  @JsonKey(name: 'user_id')
  final String? userId;
  @override
  @JsonKey(name: 'table_id')
  final String? tableId;
// Optional inline items if backend embeds them
  final List<ApiOrderItem>? _orderItems;
// Optional inline items if backend embeds them
  @override
  @JsonKey(name: 'order_items')
  List<ApiOrderItem>? get orderItems {
    final value = _orderItems;
    if (value == null) return null;
    if (_orderItems is EqualUnmodifiableListView) return _orderItems;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'ApiOrder(id: $id, orderId: $orderId, orderDate: $orderDate, orderStatus: $orderStatus, orderTotal: $orderTotal, createdAt: $createdAt, updatedAt: $updatedAt, userId: $userId, tableId: $tableId, orderItems: $orderItems)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ApiOrderImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.orderId, orderId) || other.orderId == orderId) &&
            (identical(other.orderDate, orderDate) ||
                other.orderDate == orderDate) &&
            (identical(other.orderStatus, orderStatus) ||
                other.orderStatus == orderStatus) &&
            (identical(other.orderTotal, orderTotal) ||
                other.orderTotal == orderTotal) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.tableId, tableId) || other.tableId == tableId) &&
            const DeepCollectionEquality()
                .equals(other._orderItems, _orderItems));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      orderId,
      orderDate,
      orderStatus,
      orderTotal,
      createdAt,
      updatedAt,
      userId,
      tableId,
      const DeepCollectionEquality().hash(_orderItems));

  /// Create a copy of ApiOrder
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ApiOrderImplCopyWith<_$ApiOrderImpl> get copyWith =>
      __$$ApiOrderImplCopyWithImpl<_$ApiOrderImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ApiOrderImplToJson(
      this,
    );
  }
}

abstract class _ApiOrder extends ApiOrder {
  const factory _ApiOrder(
          {required final int id,
          @JsonKey(name: 'order_id') required final String orderId,
          @JsonKey(name: 'order_date') final DateTime? orderDate,
          @JsonKey(name: 'order_status') final String? orderStatus,
          @JsonKey(name: 'order_total') required final double orderTotal,
          @JsonKey(name: 'created_at') final DateTime? createdAt,
          @JsonKey(name: 'updated_at') final DateTime? updatedAt,
          @JsonKey(name: 'user_id') final String? userId,
          @JsonKey(name: 'table_id') final String? tableId,
          @JsonKey(name: 'order_items') final List<ApiOrderItem>? orderItems}) =
      _$ApiOrderImpl;
  const _ApiOrder._() : super._();

  factory _ApiOrder.fromJson(Map<String, dynamic> json) =
      _$ApiOrderImpl.fromJson;

  @override
  int get id;
  @override
  @JsonKey(name: 'order_id')
  String get orderId;
  @override
  @JsonKey(name: 'order_date')
  DateTime? get orderDate;
  @override
  @JsonKey(name: 'order_status')
  String? get orderStatus;
  @override
  @JsonKey(name: 'order_total')
  double get orderTotal;
  @override
  @JsonKey(name: 'created_at')
  DateTime? get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt;
  @override
  @JsonKey(name: 'user_id')
  String? get userId;
  @override
  @JsonKey(name: 'table_id')
  String? get tableId; // Optional inline items if backend embeds them
  @override
  @JsonKey(name: 'order_items')
  List<ApiOrderItem>? get orderItems;

  /// Create a copy of ApiOrder
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ApiOrderImplCopyWith<_$ApiOrderImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ApiOrderItem _$ApiOrderItemFromJson(Map<String, dynamic> json) {
  return _ApiOrderItem.fromJson(json);
}

/// @nodoc
mixin _$ApiOrderItem {
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'order_item_id')
  String? get orderItemId => throw _privateConstructorUsedError;
  @JsonKey(name: 'order_id')
  String get orderId => throw _privateConstructorUsedError;
  @JsonKey(name: 'food_id')
  String get foodId => throw _privateConstructorUsedError;
  int get quantity => throw _privateConstructorUsedError;
  List<String> get customizations => throw _privateConstructorUsedError;
  @JsonKey(name: 'special_instructions')
  String? get specialInstructions => throw _privateConstructorUsedError;
  @JsonKey(name: 'unit_price')
  double? get unitPrice => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_price')
  double? get totalPrice => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this ApiOrderItem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ApiOrderItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ApiOrderItemCopyWith<ApiOrderItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ApiOrderItemCopyWith<$Res> {
  factory $ApiOrderItemCopyWith(
          ApiOrderItem value, $Res Function(ApiOrderItem) then) =
      _$ApiOrderItemCopyWithImpl<$Res, ApiOrderItem>;
  @useResult
  $Res call(
      {int id,
      @JsonKey(name: 'order_item_id') String? orderItemId,
      @JsonKey(name: 'order_id') String orderId,
      @JsonKey(name: 'food_id') String foodId,
      int quantity,
      List<String> customizations,
      @JsonKey(name: 'special_instructions') String? specialInstructions,
      @JsonKey(name: 'unit_price') double? unitPrice,
      @JsonKey(name: 'total_price') double? totalPrice,
      @JsonKey(name: 'created_at') DateTime? createdAt,
      @JsonKey(name: 'updated_at') DateTime? updatedAt});
}

/// @nodoc
class _$ApiOrderItemCopyWithImpl<$Res, $Val extends ApiOrderItem>
    implements $ApiOrderItemCopyWith<$Res> {
  _$ApiOrderItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ApiOrderItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? orderItemId = freezed,
    Object? orderId = null,
    Object? foodId = null,
    Object? quantity = null,
    Object? customizations = null,
    Object? specialInstructions = freezed,
    Object? unitPrice = freezed,
    Object? totalPrice = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      orderItemId: freezed == orderItemId
          ? _value.orderItemId
          : orderItemId // ignore: cast_nullable_to_non_nullable
              as String?,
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
      customizations: null == customizations
          ? _value.customizations
          : customizations // ignore: cast_nullable_to_non_nullable
              as List<String>,
      specialInstructions: freezed == specialInstructions
          ? _value.specialInstructions
          : specialInstructions // ignore: cast_nullable_to_non_nullable
              as String?,
      unitPrice: freezed == unitPrice
          ? _value.unitPrice
          : unitPrice // ignore: cast_nullable_to_non_nullable
              as double?,
      totalPrice: freezed == totalPrice
          ? _value.totalPrice
          : totalPrice // ignore: cast_nullable_to_non_nullable
              as double?,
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
abstract class _$$ApiOrderItemImplCopyWith<$Res>
    implements $ApiOrderItemCopyWith<$Res> {
  factory _$$ApiOrderItemImplCopyWith(
          _$ApiOrderItemImpl value, $Res Function(_$ApiOrderItemImpl) then) =
      __$$ApiOrderItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      @JsonKey(name: 'order_item_id') String? orderItemId,
      @JsonKey(name: 'order_id') String orderId,
      @JsonKey(name: 'food_id') String foodId,
      int quantity,
      List<String> customizations,
      @JsonKey(name: 'special_instructions') String? specialInstructions,
      @JsonKey(name: 'unit_price') double? unitPrice,
      @JsonKey(name: 'total_price') double? totalPrice,
      @JsonKey(name: 'created_at') DateTime? createdAt,
      @JsonKey(name: 'updated_at') DateTime? updatedAt});
}

/// @nodoc
class __$$ApiOrderItemImplCopyWithImpl<$Res>
    extends _$ApiOrderItemCopyWithImpl<$Res, _$ApiOrderItemImpl>
    implements _$$ApiOrderItemImplCopyWith<$Res> {
  __$$ApiOrderItemImplCopyWithImpl(
      _$ApiOrderItemImpl _value, $Res Function(_$ApiOrderItemImpl) _then)
      : super(_value, _then);

  /// Create a copy of ApiOrderItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? orderItemId = freezed,
    Object? orderId = null,
    Object? foodId = null,
    Object? quantity = null,
    Object? customizations = null,
    Object? specialInstructions = freezed,
    Object? unitPrice = freezed,
    Object? totalPrice = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$ApiOrderItemImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      orderItemId: freezed == orderItemId
          ? _value.orderItemId
          : orderItemId // ignore: cast_nullable_to_non_nullable
              as String?,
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
      customizations: null == customizations
          ? _value._customizations
          : customizations // ignore: cast_nullable_to_non_nullable
              as List<String>,
      specialInstructions: freezed == specialInstructions
          ? _value.specialInstructions
          : specialInstructions // ignore: cast_nullable_to_non_nullable
              as String?,
      unitPrice: freezed == unitPrice
          ? _value.unitPrice
          : unitPrice // ignore: cast_nullable_to_non_nullable
              as double?,
      totalPrice: freezed == totalPrice
          ? _value.totalPrice
          : totalPrice // ignore: cast_nullable_to_non_nullable
              as double?,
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
class _$ApiOrderItemImpl extends _ApiOrderItem {
  const _$ApiOrderItemImpl(
      {required this.id,
      @JsonKey(name: 'order_item_id') this.orderItemId,
      @JsonKey(name: 'order_id') required this.orderId,
      @JsonKey(name: 'food_id') required this.foodId,
      required this.quantity,
      final List<String> customizations = const <String>[],
      @JsonKey(name: 'special_instructions') this.specialInstructions,
      @JsonKey(name: 'unit_price') this.unitPrice,
      @JsonKey(name: 'total_price') this.totalPrice,
      @JsonKey(name: 'created_at') this.createdAt,
      @JsonKey(name: 'updated_at') this.updatedAt})
      : _customizations = customizations,
        super._();

  factory _$ApiOrderItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$ApiOrderItemImplFromJson(json);

  @override
  final int id;
  @override
  @JsonKey(name: 'order_item_id')
  final String? orderItemId;
  @override
  @JsonKey(name: 'order_id')
  final String orderId;
  @override
  @JsonKey(name: 'food_id')
  final String foodId;
  @override
  final int quantity;
  final List<String> _customizations;
  @override
  @JsonKey()
  List<String> get customizations {
    if (_customizations is EqualUnmodifiableListView) return _customizations;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_customizations);
  }

  @override
  @JsonKey(name: 'special_instructions')
  final String? specialInstructions;
  @override
  @JsonKey(name: 'unit_price')
  final double? unitPrice;
  @override
  @JsonKey(name: 'total_price')
  final double? totalPrice;
  @override
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'ApiOrderItem(id: $id, orderItemId: $orderItemId, orderId: $orderId, foodId: $foodId, quantity: $quantity, customizations: $customizations, specialInstructions: $specialInstructions, unitPrice: $unitPrice, totalPrice: $totalPrice, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ApiOrderItemImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.orderItemId, orderItemId) ||
                other.orderItemId == orderItemId) &&
            (identical(other.orderId, orderId) || other.orderId == orderId) &&
            (identical(other.foodId, foodId) || other.foodId == foodId) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            const DeepCollectionEquality()
                .equals(other._customizations, _customizations) &&
            (identical(other.specialInstructions, specialInstructions) ||
                other.specialInstructions == specialInstructions) &&
            (identical(other.unitPrice, unitPrice) ||
                other.unitPrice == unitPrice) &&
            (identical(other.totalPrice, totalPrice) ||
                other.totalPrice == totalPrice) &&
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
      orderItemId,
      orderId,
      foodId,
      quantity,
      const DeepCollectionEquality().hash(_customizations),
      specialInstructions,
      unitPrice,
      totalPrice,
      createdAt,
      updatedAt);

  /// Create a copy of ApiOrderItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ApiOrderItemImplCopyWith<_$ApiOrderItemImpl> get copyWith =>
      __$$ApiOrderItemImplCopyWithImpl<_$ApiOrderItemImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ApiOrderItemImplToJson(
      this,
    );
  }
}

abstract class _ApiOrderItem extends ApiOrderItem {
  const factory _ApiOrderItem(
      {required final int id,
      @JsonKey(name: 'order_item_id') final String? orderItemId,
      @JsonKey(name: 'order_id') required final String orderId,
      @JsonKey(name: 'food_id') required final String foodId,
      required final int quantity,
      final List<String> customizations,
      @JsonKey(name: 'special_instructions') final String? specialInstructions,
      @JsonKey(name: 'unit_price') final double? unitPrice,
      @JsonKey(name: 'total_price') final double? totalPrice,
      @JsonKey(name: 'created_at') final DateTime? createdAt,
      @JsonKey(name: 'updated_at')
      final DateTime? updatedAt}) = _$ApiOrderItemImpl;
  const _ApiOrderItem._() : super._();

  factory _ApiOrderItem.fromJson(Map<String, dynamic> json) =
      _$ApiOrderItemImpl.fromJson;

  @override
  int get id;
  @override
  @JsonKey(name: 'order_item_id')
  String? get orderItemId;
  @override
  @JsonKey(name: 'order_id')
  String get orderId;
  @override
  @JsonKey(name: 'food_id')
  String get foodId;
  @override
  int get quantity;
  @override
  List<String> get customizations;
  @override
  @JsonKey(name: 'special_instructions')
  String? get specialInstructions;
  @override
  @JsonKey(name: 'unit_price')
  double? get unitPrice;
  @override
  @JsonKey(name: 'total_price')
  double? get totalPrice;
  @override
  @JsonKey(name: 'created_at')
  DateTime? get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt;

  /// Create a copy of ApiOrderItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ApiOrderItemImplCopyWith<_$ApiOrderItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ApiOrdersPagination _$ApiOrdersPaginationFromJson(Map<String, dynamic> json) {
  return _ApiOrdersPagination.fromJson(json);
}

/// @nodoc
mixin _$ApiOrdersPagination {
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

  /// Serializes this ApiOrdersPagination to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ApiOrdersPagination
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ApiOrdersPaginationCopyWith<ApiOrdersPagination> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ApiOrdersPaginationCopyWith<$Res> {
  factory $ApiOrdersPaginationCopyWith(
          ApiOrdersPagination value, $Res Function(ApiOrdersPagination) then) =
      _$ApiOrdersPaginationCopyWithImpl<$Res, ApiOrdersPagination>;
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
class _$ApiOrdersPaginationCopyWithImpl<$Res, $Val extends ApiOrdersPagination>
    implements $ApiOrdersPaginationCopyWith<$Res> {
  _$ApiOrdersPaginationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ApiOrdersPagination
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
abstract class _$$ApiOrdersPaginationImplCopyWith<$Res>
    implements $ApiOrdersPaginationCopyWith<$Res> {
  factory _$$ApiOrdersPaginationImplCopyWith(_$ApiOrdersPaginationImpl value,
          $Res Function(_$ApiOrdersPaginationImpl) then) =
      __$$ApiOrdersPaginationImplCopyWithImpl<$Res>;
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
class __$$ApiOrdersPaginationImplCopyWithImpl<$Res>
    extends _$ApiOrdersPaginationCopyWithImpl<$Res, _$ApiOrdersPaginationImpl>
    implements _$$ApiOrdersPaginationImplCopyWith<$Res> {
  __$$ApiOrdersPaginationImplCopyWithImpl(_$ApiOrdersPaginationImpl _value,
      $Res Function(_$ApiOrdersPaginationImpl) _then)
      : super(_value, _then);

  /// Create a copy of ApiOrdersPagination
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
    return _then(_$ApiOrdersPaginationImpl(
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
class _$ApiOrdersPaginationImpl extends _ApiOrdersPagination {
  const _$ApiOrdersPaginationImpl(
      {required this.page,
      required this.limit,
      required this.total,
      @JsonKey(name: 'total_pages') required this.totalPages,
      @JsonKey(name: 'has_next') required this.hasNext,
      @JsonKey(name: 'has_prev') required this.hasPrev,
      @JsonKey(name: 'next_page') this.nextPage,
      @JsonKey(name: 'prev_page') this.prevPage})
      : super._();

  factory _$ApiOrdersPaginationImpl.fromJson(Map<String, dynamic> json) =>
      _$$ApiOrdersPaginationImplFromJson(json);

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
    return 'ApiOrdersPagination(page: $page, limit: $limit, total: $total, totalPages: $totalPages, hasNext: $hasNext, hasPrev: $hasPrev, nextPage: $nextPage, prevPage: $prevPage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ApiOrdersPaginationImpl &&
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

  /// Create a copy of ApiOrdersPagination
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ApiOrdersPaginationImplCopyWith<_$ApiOrdersPaginationImpl> get copyWith =>
      __$$ApiOrdersPaginationImplCopyWithImpl<_$ApiOrdersPaginationImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ApiOrdersPaginationImplToJson(
      this,
    );
  }
}

abstract class _ApiOrdersPagination extends ApiOrdersPagination {
  const factory _ApiOrdersPagination(
          {required final int page,
          required final int limit,
          required final int total,
          @JsonKey(name: 'total_pages') required final int totalPages,
          @JsonKey(name: 'has_next') required final bool hasNext,
          @JsonKey(name: 'has_prev') required final bool hasPrev,
          @JsonKey(name: 'next_page') final int? nextPage,
          @JsonKey(name: 'prev_page') final int? prevPage}) =
      _$ApiOrdersPaginationImpl;
  const _ApiOrdersPagination._() : super._();

  factory _ApiOrdersPagination.fromJson(Map<String, dynamic> json) =
      _$ApiOrdersPaginationImpl.fromJson;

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

  /// Create a copy of ApiOrdersPagination
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ApiOrdersPaginationImplCopyWith<_$ApiOrdersPaginationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ApiOrdersResponse _$ApiOrdersResponseFromJson(Map<String, dynamic> json) {
  return _ApiOrdersResponse.fromJson(json);
}

/// @nodoc
mixin _$ApiOrdersResponse {
  List<ApiOrder> get data => throw _privateConstructorUsedError;
  ApiOrdersPagination get pagination => throw _privateConstructorUsedError;

  /// Serializes this ApiOrdersResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ApiOrdersResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ApiOrdersResponseCopyWith<ApiOrdersResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ApiOrdersResponseCopyWith<$Res> {
  factory $ApiOrdersResponseCopyWith(
          ApiOrdersResponse value, $Res Function(ApiOrdersResponse) then) =
      _$ApiOrdersResponseCopyWithImpl<$Res, ApiOrdersResponse>;
  @useResult
  $Res call({List<ApiOrder> data, ApiOrdersPagination pagination});

  $ApiOrdersPaginationCopyWith<$Res> get pagination;
}

/// @nodoc
class _$ApiOrdersResponseCopyWithImpl<$Res, $Val extends ApiOrdersResponse>
    implements $ApiOrdersResponseCopyWith<$Res> {
  _$ApiOrdersResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ApiOrdersResponse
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
              as List<ApiOrder>,
      pagination: null == pagination
          ? _value.pagination
          : pagination // ignore: cast_nullable_to_non_nullable
              as ApiOrdersPagination,
    ) as $Val);
  }

  /// Create a copy of ApiOrdersResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ApiOrdersPaginationCopyWith<$Res> get pagination {
    return $ApiOrdersPaginationCopyWith<$Res>(_value.pagination, (value) {
      return _then(_value.copyWith(pagination: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ApiOrdersResponseImplCopyWith<$Res>
    implements $ApiOrdersResponseCopyWith<$Res> {
  factory _$$ApiOrdersResponseImplCopyWith(_$ApiOrdersResponseImpl value,
          $Res Function(_$ApiOrdersResponseImpl) then) =
      __$$ApiOrdersResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<ApiOrder> data, ApiOrdersPagination pagination});

  @override
  $ApiOrdersPaginationCopyWith<$Res> get pagination;
}

/// @nodoc
class __$$ApiOrdersResponseImplCopyWithImpl<$Res>
    extends _$ApiOrdersResponseCopyWithImpl<$Res, _$ApiOrdersResponseImpl>
    implements _$$ApiOrdersResponseImplCopyWith<$Res> {
  __$$ApiOrdersResponseImplCopyWithImpl(_$ApiOrdersResponseImpl _value,
      $Res Function(_$ApiOrdersResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of ApiOrdersResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? pagination = null,
  }) {
    return _then(_$ApiOrdersResponseImpl(
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<ApiOrder>,
      pagination: null == pagination
          ? _value.pagination
          : pagination // ignore: cast_nullable_to_non_nullable
              as ApiOrdersPagination,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ApiOrdersResponseImpl extends _ApiOrdersResponse {
  const _$ApiOrdersResponseImpl(
      {required final List<ApiOrder> data, required this.pagination})
      : _data = data,
        super._();

  factory _$ApiOrdersResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$ApiOrdersResponseImplFromJson(json);

  final List<ApiOrder> _data;
  @override
  List<ApiOrder> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  final ApiOrdersPagination pagination;

  @override
  String toString() {
    return 'ApiOrdersResponse(data: $data, pagination: $pagination)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ApiOrdersResponseImpl &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            (identical(other.pagination, pagination) ||
                other.pagination == pagination));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_data), pagination);

  /// Create a copy of ApiOrdersResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ApiOrdersResponseImplCopyWith<_$ApiOrdersResponseImpl> get copyWith =>
      __$$ApiOrdersResponseImplCopyWithImpl<_$ApiOrdersResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ApiOrdersResponseImplToJson(
      this,
    );
  }
}

abstract class _ApiOrdersResponse extends ApiOrdersResponse {
  const factory _ApiOrdersResponse(
      {required final List<ApiOrder> data,
      required final ApiOrdersPagination pagination}) = _$ApiOrdersResponseImpl;
  const _ApiOrdersResponse._() : super._();

  factory _ApiOrdersResponse.fromJson(Map<String, dynamic> json) =
      _$ApiOrdersResponseImpl.fromJson;

  @override
  List<ApiOrder> get data;
  @override
  ApiOrdersPagination get pagination;

  /// Create a copy of ApiOrdersResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ApiOrdersResponseImplCopyWith<_$ApiOrdersResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UserOrder _$UserOrderFromJson(Map<String, dynamic> json) {
  return _UserOrder.fromJson(json);
}

/// @nodoc
mixin _$UserOrder {
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'order_id')
  String get orderId => throw _privateConstructorUsedError;
  @JsonKey(name: 'order_date')
  DateTime? get orderDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'order_status')
  String? get orderStatus => throw _privateConstructorUsedError;
  @JsonKey(name: 'order_total')
  double get orderTotal => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'order_items')
  List<ApiOrderItem>? get orderItems => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_id')
  String? get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'table_id')
  String? get tableId => throw _privateConstructorUsedError;

  /// Serializes this UserOrder to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserOrder
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserOrderCopyWith<UserOrder> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserOrderCopyWith<$Res> {
  factory $UserOrderCopyWith(UserOrder value, $Res Function(UserOrder) then) =
      _$UserOrderCopyWithImpl<$Res, UserOrder>;
  @useResult
  $Res call(
      {int id,
      @JsonKey(name: 'order_id') String orderId,
      @JsonKey(name: 'order_date') DateTime? orderDate,
      @JsonKey(name: 'order_status') String? orderStatus,
      @JsonKey(name: 'order_total') double orderTotal,
      @JsonKey(name: 'created_at') DateTime? createdAt,
      @JsonKey(name: 'updated_at') DateTime? updatedAt,
      @JsonKey(name: 'order_items') List<ApiOrderItem>? orderItems,
      @JsonKey(name: 'user_id') String? userId,
      @JsonKey(name: 'table_id') String? tableId});
}

/// @nodoc
class _$UserOrderCopyWithImpl<$Res, $Val extends UserOrder>
    implements $UserOrderCopyWith<$Res> {
  _$UserOrderCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserOrder
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? orderId = null,
    Object? orderDate = freezed,
    Object? orderStatus = freezed,
    Object? orderTotal = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? orderItems = freezed,
    Object? userId = freezed,
    Object? tableId = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      orderId: null == orderId
          ? _value.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as String,
      orderDate: freezed == orderDate
          ? _value.orderDate
          : orderDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      orderStatus: freezed == orderStatus
          ? _value.orderStatus
          : orderStatus // ignore: cast_nullable_to_non_nullable
              as String?,
      orderTotal: null == orderTotal
          ? _value.orderTotal
          : orderTotal // ignore: cast_nullable_to_non_nullable
              as double,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      orderItems: freezed == orderItems
          ? _value.orderItems
          : orderItems // ignore: cast_nullable_to_non_nullable
              as List<ApiOrderItem>?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      tableId: freezed == tableId
          ? _value.tableId
          : tableId // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserOrderImplCopyWith<$Res>
    implements $UserOrderCopyWith<$Res> {
  factory _$$UserOrderImplCopyWith(
          _$UserOrderImpl value, $Res Function(_$UserOrderImpl) then) =
      __$$UserOrderImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      @JsonKey(name: 'order_id') String orderId,
      @JsonKey(name: 'order_date') DateTime? orderDate,
      @JsonKey(name: 'order_status') String? orderStatus,
      @JsonKey(name: 'order_total') double orderTotal,
      @JsonKey(name: 'created_at') DateTime? createdAt,
      @JsonKey(name: 'updated_at') DateTime? updatedAt,
      @JsonKey(name: 'order_items') List<ApiOrderItem>? orderItems,
      @JsonKey(name: 'user_id') String? userId,
      @JsonKey(name: 'table_id') String? tableId});
}

/// @nodoc
class __$$UserOrderImplCopyWithImpl<$Res>
    extends _$UserOrderCopyWithImpl<$Res, _$UserOrderImpl>
    implements _$$UserOrderImplCopyWith<$Res> {
  __$$UserOrderImplCopyWithImpl(
      _$UserOrderImpl _value, $Res Function(_$UserOrderImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserOrder
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? orderId = null,
    Object? orderDate = freezed,
    Object? orderStatus = freezed,
    Object? orderTotal = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? orderItems = freezed,
    Object? userId = freezed,
    Object? tableId = freezed,
  }) {
    return _then(_$UserOrderImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      orderId: null == orderId
          ? _value.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as String,
      orderDate: freezed == orderDate
          ? _value.orderDate
          : orderDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      orderStatus: freezed == orderStatus
          ? _value.orderStatus
          : orderStatus // ignore: cast_nullable_to_non_nullable
              as String?,
      orderTotal: null == orderTotal
          ? _value.orderTotal
          : orderTotal // ignore: cast_nullable_to_non_nullable
              as double,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      orderItems: freezed == orderItems
          ? _value._orderItems
          : orderItems // ignore: cast_nullable_to_non_nullable
              as List<ApiOrderItem>?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      tableId: freezed == tableId
          ? _value.tableId
          : tableId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserOrderImpl implements _UserOrder {
  const _$UserOrderImpl(
      {required this.id,
      @JsonKey(name: 'order_id') required this.orderId,
      @JsonKey(name: 'order_date') this.orderDate,
      @JsonKey(name: 'order_status') this.orderStatus,
      @JsonKey(name: 'order_total') required this.orderTotal,
      @JsonKey(name: 'created_at') this.createdAt,
      @JsonKey(name: 'updated_at') this.updatedAt,
      @JsonKey(name: 'order_items') final List<ApiOrderItem>? orderItems,
      @JsonKey(name: 'user_id') this.userId,
      @JsonKey(name: 'table_id') this.tableId})
      : _orderItems = orderItems;

  factory _$UserOrderImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserOrderImplFromJson(json);

  @override
  final int id;
  @override
  @JsonKey(name: 'order_id')
  final String orderId;
  @override
  @JsonKey(name: 'order_date')
  final DateTime? orderDate;
  @override
  @JsonKey(name: 'order_status')
  final String? orderStatus;
  @override
  @JsonKey(name: 'order_total')
  final double orderTotal;
  @override
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;
  final List<ApiOrderItem>? _orderItems;
  @override
  @JsonKey(name: 'order_items')
  List<ApiOrderItem>? get orderItems {
    final value = _orderItems;
    if (value == null) return null;
    if (_orderItems is EqualUnmodifiableListView) return _orderItems;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: 'user_id')
  final String? userId;
  @override
  @JsonKey(name: 'table_id')
  final String? tableId;

  @override
  String toString() {
    return 'UserOrder(id: $id, orderId: $orderId, orderDate: $orderDate, orderStatus: $orderStatus, orderTotal: $orderTotal, createdAt: $createdAt, updatedAt: $updatedAt, orderItems: $orderItems, userId: $userId, tableId: $tableId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserOrderImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.orderId, orderId) || other.orderId == orderId) &&
            (identical(other.orderDate, orderDate) ||
                other.orderDate == orderDate) &&
            (identical(other.orderStatus, orderStatus) ||
                other.orderStatus == orderStatus) &&
            (identical(other.orderTotal, orderTotal) ||
                other.orderTotal == orderTotal) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            const DeepCollectionEquality()
                .equals(other._orderItems, _orderItems) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.tableId, tableId) || other.tableId == tableId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      orderId,
      orderDate,
      orderStatus,
      orderTotal,
      createdAt,
      updatedAt,
      const DeepCollectionEquality().hash(_orderItems),
      userId,
      tableId);

  /// Create a copy of UserOrder
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserOrderImplCopyWith<_$UserOrderImpl> get copyWith =>
      __$$UserOrderImplCopyWithImpl<_$UserOrderImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserOrderImplToJson(
      this,
    );
  }
}

abstract class _UserOrder implements UserOrder {
  const factory _UserOrder(
      {required final int id,
      @JsonKey(name: 'order_id') required final String orderId,
      @JsonKey(name: 'order_date') final DateTime? orderDate,
      @JsonKey(name: 'order_status') final String? orderStatus,
      @JsonKey(name: 'order_total') required final double orderTotal,
      @JsonKey(name: 'created_at') final DateTime? createdAt,
      @JsonKey(name: 'updated_at') final DateTime? updatedAt,
      @JsonKey(name: 'order_items') final List<ApiOrderItem>? orderItems,
      @JsonKey(name: 'user_id') final String? userId,
      @JsonKey(name: 'table_id') final String? tableId}) = _$UserOrderImpl;

  factory _UserOrder.fromJson(Map<String, dynamic> json) =
      _$UserOrderImpl.fromJson;

  @override
  int get id;
  @override
  @JsonKey(name: 'order_id')
  String get orderId;
  @override
  @JsonKey(name: 'order_date')
  DateTime? get orderDate;
  @override
  @JsonKey(name: 'order_status')
  String? get orderStatus;
  @override
  @JsonKey(name: 'order_total')
  double get orderTotal;
  @override
  @JsonKey(name: 'created_at')
  DateTime? get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  DateTime? get updatedAt;
  @override
  @JsonKey(name: 'order_items')
  List<ApiOrderItem>? get orderItems;
  @override
  @JsonKey(name: 'user_id')
  String? get userId;
  @override
  @JsonKey(name: 'table_id')
  String? get tableId;

  /// Create a copy of UserOrder
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserOrderImplCopyWith<_$UserOrderImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UserOrdersPagination _$UserOrdersPaginationFromJson(Map<String, dynamic> json) {
  return _UserOrdersPagination.fromJson(json);
}

/// @nodoc
mixin _$UserOrdersPagination {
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

  /// Serializes this UserOrdersPagination to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserOrdersPagination
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserOrdersPaginationCopyWith<UserOrdersPagination> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserOrdersPaginationCopyWith<$Res> {
  factory $UserOrdersPaginationCopyWith(UserOrdersPagination value,
          $Res Function(UserOrdersPagination) then) =
      _$UserOrdersPaginationCopyWithImpl<$Res, UserOrdersPagination>;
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
class _$UserOrdersPaginationCopyWithImpl<$Res,
        $Val extends UserOrdersPagination>
    implements $UserOrdersPaginationCopyWith<$Res> {
  _$UserOrdersPaginationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserOrdersPagination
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
abstract class _$$UserOrdersPaginationImplCopyWith<$Res>
    implements $UserOrdersPaginationCopyWith<$Res> {
  factory _$$UserOrdersPaginationImplCopyWith(_$UserOrdersPaginationImpl value,
          $Res Function(_$UserOrdersPaginationImpl) then) =
      __$$UserOrdersPaginationImplCopyWithImpl<$Res>;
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
class __$$UserOrdersPaginationImplCopyWithImpl<$Res>
    extends _$UserOrdersPaginationCopyWithImpl<$Res, _$UserOrdersPaginationImpl>
    implements _$$UserOrdersPaginationImplCopyWith<$Res> {
  __$$UserOrdersPaginationImplCopyWithImpl(_$UserOrdersPaginationImpl _value,
      $Res Function(_$UserOrdersPaginationImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserOrdersPagination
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
    return _then(_$UserOrdersPaginationImpl(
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
class _$UserOrdersPaginationImpl implements _UserOrdersPagination {
  const _$UserOrdersPaginationImpl(
      {required this.page,
      required this.limit,
      required this.total,
      @JsonKey(name: 'total_pages') required this.totalPages,
      @JsonKey(name: 'has_next') required this.hasNext,
      @JsonKey(name: 'has_prev') required this.hasPrev,
      @JsonKey(name: 'next_page') this.nextPage,
      @JsonKey(name: 'prev_page') this.prevPage});

  factory _$UserOrdersPaginationImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserOrdersPaginationImplFromJson(json);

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
    return 'UserOrdersPagination(page: $page, limit: $limit, total: $total, totalPages: $totalPages, hasNext: $hasNext, hasPrev: $hasPrev, nextPage: $nextPage, prevPage: $prevPage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserOrdersPaginationImpl &&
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

  /// Create a copy of UserOrdersPagination
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserOrdersPaginationImplCopyWith<_$UserOrdersPaginationImpl>
      get copyWith =>
          __$$UserOrdersPaginationImplCopyWithImpl<_$UserOrdersPaginationImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserOrdersPaginationImplToJson(
      this,
    );
  }
}

abstract class _UserOrdersPagination implements UserOrdersPagination {
  const factory _UserOrdersPagination(
          {required final int page,
          required final int limit,
          required final int total,
          @JsonKey(name: 'total_pages') required final int totalPages,
          @JsonKey(name: 'has_next') required final bool hasNext,
          @JsonKey(name: 'has_prev') required final bool hasPrev,
          @JsonKey(name: 'next_page') final int? nextPage,
          @JsonKey(name: 'prev_page') final int? prevPage}) =
      _$UserOrdersPaginationImpl;

  factory _UserOrdersPagination.fromJson(Map<String, dynamic> json) =
      _$UserOrdersPaginationImpl.fromJson;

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

  /// Create a copy of UserOrdersPagination
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserOrdersPaginationImplCopyWith<_$UserOrdersPaginationImpl>
      get copyWith => throw _privateConstructorUsedError;
}

UserOrdersResponse _$UserOrdersResponseFromJson(Map<String, dynamic> json) {
  return _UserOrdersResponse.fromJson(json);
}

/// @nodoc
mixin _$UserOrdersResponse {
  List<UserOrder> get data => throw _privateConstructorUsedError;
  UserOrdersPagination get pagination => throw _privateConstructorUsedError;

  /// Serializes this UserOrdersResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserOrdersResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserOrdersResponseCopyWith<UserOrdersResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserOrdersResponseCopyWith<$Res> {
  factory $UserOrdersResponseCopyWith(
          UserOrdersResponse value, $Res Function(UserOrdersResponse) then) =
      _$UserOrdersResponseCopyWithImpl<$Res, UserOrdersResponse>;
  @useResult
  $Res call({List<UserOrder> data, UserOrdersPagination pagination});

  $UserOrdersPaginationCopyWith<$Res> get pagination;
}

/// @nodoc
class _$UserOrdersResponseCopyWithImpl<$Res, $Val extends UserOrdersResponse>
    implements $UserOrdersResponseCopyWith<$Res> {
  _$UserOrdersResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserOrdersResponse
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
              as List<UserOrder>,
      pagination: null == pagination
          ? _value.pagination
          : pagination // ignore: cast_nullable_to_non_nullable
              as UserOrdersPagination,
    ) as $Val);
  }

  /// Create a copy of UserOrdersResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserOrdersPaginationCopyWith<$Res> get pagination {
    return $UserOrdersPaginationCopyWith<$Res>(_value.pagination, (value) {
      return _then(_value.copyWith(pagination: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$UserOrdersResponseImplCopyWith<$Res>
    implements $UserOrdersResponseCopyWith<$Res> {
  factory _$$UserOrdersResponseImplCopyWith(_$UserOrdersResponseImpl value,
          $Res Function(_$UserOrdersResponseImpl) then) =
      __$$UserOrdersResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<UserOrder> data, UserOrdersPagination pagination});

  @override
  $UserOrdersPaginationCopyWith<$Res> get pagination;
}

/// @nodoc
class __$$UserOrdersResponseImplCopyWithImpl<$Res>
    extends _$UserOrdersResponseCopyWithImpl<$Res, _$UserOrdersResponseImpl>
    implements _$$UserOrdersResponseImplCopyWith<$Res> {
  __$$UserOrdersResponseImplCopyWithImpl(_$UserOrdersResponseImpl _value,
      $Res Function(_$UserOrdersResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserOrdersResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? pagination = null,
  }) {
    return _then(_$UserOrdersResponseImpl(
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<UserOrder>,
      pagination: null == pagination
          ? _value.pagination
          : pagination // ignore: cast_nullable_to_non_nullable
              as UserOrdersPagination,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserOrdersResponseImpl extends _UserOrdersResponse {
  const _$UserOrdersResponseImpl(
      {required final List<UserOrder> data, required this.pagination})
      : _data = data,
        super._();

  factory _$UserOrdersResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserOrdersResponseImplFromJson(json);

  final List<UserOrder> _data;
  @override
  List<UserOrder> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  final UserOrdersPagination pagination;

  @override
  String toString() {
    return 'UserOrdersResponse(data: $data, pagination: $pagination)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserOrdersResponseImpl &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            (identical(other.pagination, pagination) ||
                other.pagination == pagination));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_data), pagination);

  /// Create a copy of UserOrdersResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserOrdersResponseImplCopyWith<_$UserOrdersResponseImpl> get copyWith =>
      __$$UserOrdersResponseImplCopyWithImpl<_$UserOrdersResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserOrdersResponseImplToJson(
      this,
    );
  }
}

abstract class _UserOrdersResponse extends UserOrdersResponse {
  const factory _UserOrdersResponse(
          {required final List<UserOrder> data,
          required final UserOrdersPagination pagination}) =
      _$UserOrdersResponseImpl;
  const _UserOrdersResponse._() : super._();

  factory _UserOrdersResponse.fromJson(Map<String, dynamic> json) =
      _$UserOrdersResponseImpl.fromJson;

  @override
  List<UserOrder> get data;
  @override
  UserOrdersPagination get pagination;

  /// Create a copy of UserOrdersResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserOrdersResponseImplCopyWith<_$UserOrdersResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
