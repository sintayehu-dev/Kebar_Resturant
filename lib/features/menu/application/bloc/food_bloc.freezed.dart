// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'food_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$FoodEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() fetchFood,
    required TResult Function() loadMoreFood,
    required TResult Function() refreshFood,
    required TResult Function(String query) searchFood,
    required TResult Function(String categoryId) getFoodByCategory,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? fetchFood,
    TResult? Function()? loadMoreFood,
    TResult? Function()? refreshFood,
    TResult? Function(String query)? searchFood,
    TResult? Function(String categoryId)? getFoodByCategory,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? fetchFood,
    TResult Function()? loadMoreFood,
    TResult Function()? refreshFood,
    TResult Function(String query)? searchFood,
    TResult Function(String categoryId)? getFoodByCategory,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(FetchFood value) fetchFood,
    required TResult Function(LoadMoreFood value) loadMoreFood,
    required TResult Function(RefreshFood value) refreshFood,
    required TResult Function(SearchFood value) searchFood,
    required TResult Function(GetFoodByCategory value) getFoodByCategory,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(FetchFood value)? fetchFood,
    TResult? Function(LoadMoreFood value)? loadMoreFood,
    TResult? Function(RefreshFood value)? refreshFood,
    TResult? Function(SearchFood value)? searchFood,
    TResult? Function(GetFoodByCategory value)? getFoodByCategory,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(FetchFood value)? fetchFood,
    TResult Function(LoadMoreFood value)? loadMoreFood,
    TResult Function(RefreshFood value)? refreshFood,
    TResult Function(SearchFood value)? searchFood,
    TResult Function(GetFoodByCategory value)? getFoodByCategory,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FoodEventCopyWith<$Res> {
  factory $FoodEventCopyWith(FoodEvent value, $Res Function(FoodEvent) then) =
      _$FoodEventCopyWithImpl<$Res, FoodEvent>;
}

/// @nodoc
class _$FoodEventCopyWithImpl<$Res, $Val extends FoodEvent>
    implements $FoodEventCopyWith<$Res> {
  _$FoodEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FoodEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$FetchFoodImplCopyWith<$Res> {
  factory _$$FetchFoodImplCopyWith(
          _$FetchFoodImpl value, $Res Function(_$FetchFoodImpl) then) =
      __$$FetchFoodImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$FetchFoodImplCopyWithImpl<$Res>
    extends _$FoodEventCopyWithImpl<$Res, _$FetchFoodImpl>
    implements _$$FetchFoodImplCopyWith<$Res> {
  __$$FetchFoodImplCopyWithImpl(
      _$FetchFoodImpl _value, $Res Function(_$FetchFoodImpl) _then)
      : super(_value, _then);

  /// Create a copy of FoodEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$FetchFoodImpl implements FetchFood {
  const _$FetchFoodImpl();

  @override
  String toString() {
    return 'FoodEvent.fetchFood()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$FetchFoodImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() fetchFood,
    required TResult Function() loadMoreFood,
    required TResult Function() refreshFood,
    required TResult Function(String query) searchFood,
    required TResult Function(String categoryId) getFoodByCategory,
  }) {
    return fetchFood();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? fetchFood,
    TResult? Function()? loadMoreFood,
    TResult? Function()? refreshFood,
    TResult? Function(String query)? searchFood,
    TResult? Function(String categoryId)? getFoodByCategory,
  }) {
    return fetchFood?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? fetchFood,
    TResult Function()? loadMoreFood,
    TResult Function()? refreshFood,
    TResult Function(String query)? searchFood,
    TResult Function(String categoryId)? getFoodByCategory,
    required TResult orElse(),
  }) {
    if (fetchFood != null) {
      return fetchFood();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(FetchFood value) fetchFood,
    required TResult Function(LoadMoreFood value) loadMoreFood,
    required TResult Function(RefreshFood value) refreshFood,
    required TResult Function(SearchFood value) searchFood,
    required TResult Function(GetFoodByCategory value) getFoodByCategory,
  }) {
    return fetchFood(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(FetchFood value)? fetchFood,
    TResult? Function(LoadMoreFood value)? loadMoreFood,
    TResult? Function(RefreshFood value)? refreshFood,
    TResult? Function(SearchFood value)? searchFood,
    TResult? Function(GetFoodByCategory value)? getFoodByCategory,
  }) {
    return fetchFood?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(FetchFood value)? fetchFood,
    TResult Function(LoadMoreFood value)? loadMoreFood,
    TResult Function(RefreshFood value)? refreshFood,
    TResult Function(SearchFood value)? searchFood,
    TResult Function(GetFoodByCategory value)? getFoodByCategory,
    required TResult orElse(),
  }) {
    if (fetchFood != null) {
      return fetchFood(this);
    }
    return orElse();
  }
}

abstract class FetchFood implements FoodEvent {
  const factory FetchFood() = _$FetchFoodImpl;
}

/// @nodoc
abstract class _$$LoadMoreFoodImplCopyWith<$Res> {
  factory _$$LoadMoreFoodImplCopyWith(
          _$LoadMoreFoodImpl value, $Res Function(_$LoadMoreFoodImpl) then) =
      __$$LoadMoreFoodImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadMoreFoodImplCopyWithImpl<$Res>
    extends _$FoodEventCopyWithImpl<$Res, _$LoadMoreFoodImpl>
    implements _$$LoadMoreFoodImplCopyWith<$Res> {
  __$$LoadMoreFoodImplCopyWithImpl(
      _$LoadMoreFoodImpl _value, $Res Function(_$LoadMoreFoodImpl) _then)
      : super(_value, _then);

  /// Create a copy of FoodEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LoadMoreFoodImpl implements LoadMoreFood {
  const _$LoadMoreFoodImpl();

  @override
  String toString() {
    return 'FoodEvent.loadMoreFood()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LoadMoreFoodImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() fetchFood,
    required TResult Function() loadMoreFood,
    required TResult Function() refreshFood,
    required TResult Function(String query) searchFood,
    required TResult Function(String categoryId) getFoodByCategory,
  }) {
    return loadMoreFood();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? fetchFood,
    TResult? Function()? loadMoreFood,
    TResult? Function()? refreshFood,
    TResult? Function(String query)? searchFood,
    TResult? Function(String categoryId)? getFoodByCategory,
  }) {
    return loadMoreFood?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? fetchFood,
    TResult Function()? loadMoreFood,
    TResult Function()? refreshFood,
    TResult Function(String query)? searchFood,
    TResult Function(String categoryId)? getFoodByCategory,
    required TResult orElse(),
  }) {
    if (loadMoreFood != null) {
      return loadMoreFood();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(FetchFood value) fetchFood,
    required TResult Function(LoadMoreFood value) loadMoreFood,
    required TResult Function(RefreshFood value) refreshFood,
    required TResult Function(SearchFood value) searchFood,
    required TResult Function(GetFoodByCategory value) getFoodByCategory,
  }) {
    return loadMoreFood(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(FetchFood value)? fetchFood,
    TResult? Function(LoadMoreFood value)? loadMoreFood,
    TResult? Function(RefreshFood value)? refreshFood,
    TResult? Function(SearchFood value)? searchFood,
    TResult? Function(GetFoodByCategory value)? getFoodByCategory,
  }) {
    return loadMoreFood?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(FetchFood value)? fetchFood,
    TResult Function(LoadMoreFood value)? loadMoreFood,
    TResult Function(RefreshFood value)? refreshFood,
    TResult Function(SearchFood value)? searchFood,
    TResult Function(GetFoodByCategory value)? getFoodByCategory,
    required TResult orElse(),
  }) {
    if (loadMoreFood != null) {
      return loadMoreFood(this);
    }
    return orElse();
  }
}

abstract class LoadMoreFood implements FoodEvent {
  const factory LoadMoreFood() = _$LoadMoreFoodImpl;
}

/// @nodoc
abstract class _$$RefreshFoodImplCopyWith<$Res> {
  factory _$$RefreshFoodImplCopyWith(
          _$RefreshFoodImpl value, $Res Function(_$RefreshFoodImpl) then) =
      __$$RefreshFoodImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$RefreshFoodImplCopyWithImpl<$Res>
    extends _$FoodEventCopyWithImpl<$Res, _$RefreshFoodImpl>
    implements _$$RefreshFoodImplCopyWith<$Res> {
  __$$RefreshFoodImplCopyWithImpl(
      _$RefreshFoodImpl _value, $Res Function(_$RefreshFoodImpl) _then)
      : super(_value, _then);

  /// Create a copy of FoodEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$RefreshFoodImpl implements RefreshFood {
  const _$RefreshFoodImpl();

  @override
  String toString() {
    return 'FoodEvent.refreshFood()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$RefreshFoodImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() fetchFood,
    required TResult Function() loadMoreFood,
    required TResult Function() refreshFood,
    required TResult Function(String query) searchFood,
    required TResult Function(String categoryId) getFoodByCategory,
  }) {
    return refreshFood();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? fetchFood,
    TResult? Function()? loadMoreFood,
    TResult? Function()? refreshFood,
    TResult? Function(String query)? searchFood,
    TResult? Function(String categoryId)? getFoodByCategory,
  }) {
    return refreshFood?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? fetchFood,
    TResult Function()? loadMoreFood,
    TResult Function()? refreshFood,
    TResult Function(String query)? searchFood,
    TResult Function(String categoryId)? getFoodByCategory,
    required TResult orElse(),
  }) {
    if (refreshFood != null) {
      return refreshFood();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(FetchFood value) fetchFood,
    required TResult Function(LoadMoreFood value) loadMoreFood,
    required TResult Function(RefreshFood value) refreshFood,
    required TResult Function(SearchFood value) searchFood,
    required TResult Function(GetFoodByCategory value) getFoodByCategory,
  }) {
    return refreshFood(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(FetchFood value)? fetchFood,
    TResult? Function(LoadMoreFood value)? loadMoreFood,
    TResult? Function(RefreshFood value)? refreshFood,
    TResult? Function(SearchFood value)? searchFood,
    TResult? Function(GetFoodByCategory value)? getFoodByCategory,
  }) {
    return refreshFood?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(FetchFood value)? fetchFood,
    TResult Function(LoadMoreFood value)? loadMoreFood,
    TResult Function(RefreshFood value)? refreshFood,
    TResult Function(SearchFood value)? searchFood,
    TResult Function(GetFoodByCategory value)? getFoodByCategory,
    required TResult orElse(),
  }) {
    if (refreshFood != null) {
      return refreshFood(this);
    }
    return orElse();
  }
}

abstract class RefreshFood implements FoodEvent {
  const factory RefreshFood() = _$RefreshFoodImpl;
}

/// @nodoc
abstract class _$$SearchFoodImplCopyWith<$Res> {
  factory _$$SearchFoodImplCopyWith(
          _$SearchFoodImpl value, $Res Function(_$SearchFoodImpl) then) =
      __$$SearchFoodImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String query});
}

/// @nodoc
class __$$SearchFoodImplCopyWithImpl<$Res>
    extends _$FoodEventCopyWithImpl<$Res, _$SearchFoodImpl>
    implements _$$SearchFoodImplCopyWith<$Res> {
  __$$SearchFoodImplCopyWithImpl(
      _$SearchFoodImpl _value, $Res Function(_$SearchFoodImpl) _then)
      : super(_value, _then);

  /// Create a copy of FoodEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? query = null,
  }) {
    return _then(_$SearchFoodImpl(
      null == query
          ? _value.query
          : query // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$SearchFoodImpl implements SearchFood {
  const _$SearchFoodImpl(this.query);

  @override
  final String query;

  @override
  String toString() {
    return 'FoodEvent.searchFood(query: $query)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SearchFoodImpl &&
            (identical(other.query, query) || other.query == query));
  }

  @override
  int get hashCode => Object.hash(runtimeType, query);

  /// Create a copy of FoodEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SearchFoodImplCopyWith<_$SearchFoodImpl> get copyWith =>
      __$$SearchFoodImplCopyWithImpl<_$SearchFoodImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() fetchFood,
    required TResult Function() loadMoreFood,
    required TResult Function() refreshFood,
    required TResult Function(String query) searchFood,
    required TResult Function(String categoryId) getFoodByCategory,
  }) {
    return searchFood(query);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? fetchFood,
    TResult? Function()? loadMoreFood,
    TResult? Function()? refreshFood,
    TResult? Function(String query)? searchFood,
    TResult? Function(String categoryId)? getFoodByCategory,
  }) {
    return searchFood?.call(query);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? fetchFood,
    TResult Function()? loadMoreFood,
    TResult Function()? refreshFood,
    TResult Function(String query)? searchFood,
    TResult Function(String categoryId)? getFoodByCategory,
    required TResult orElse(),
  }) {
    if (searchFood != null) {
      return searchFood(query);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(FetchFood value) fetchFood,
    required TResult Function(LoadMoreFood value) loadMoreFood,
    required TResult Function(RefreshFood value) refreshFood,
    required TResult Function(SearchFood value) searchFood,
    required TResult Function(GetFoodByCategory value) getFoodByCategory,
  }) {
    return searchFood(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(FetchFood value)? fetchFood,
    TResult? Function(LoadMoreFood value)? loadMoreFood,
    TResult? Function(RefreshFood value)? refreshFood,
    TResult? Function(SearchFood value)? searchFood,
    TResult? Function(GetFoodByCategory value)? getFoodByCategory,
  }) {
    return searchFood?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(FetchFood value)? fetchFood,
    TResult Function(LoadMoreFood value)? loadMoreFood,
    TResult Function(RefreshFood value)? refreshFood,
    TResult Function(SearchFood value)? searchFood,
    TResult Function(GetFoodByCategory value)? getFoodByCategory,
    required TResult orElse(),
  }) {
    if (searchFood != null) {
      return searchFood(this);
    }
    return orElse();
  }
}

abstract class SearchFood implements FoodEvent {
  const factory SearchFood(final String query) = _$SearchFoodImpl;

  String get query;

  /// Create a copy of FoodEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SearchFoodImplCopyWith<_$SearchFoodImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$GetFoodByCategoryImplCopyWith<$Res> {
  factory _$$GetFoodByCategoryImplCopyWith(_$GetFoodByCategoryImpl value,
          $Res Function(_$GetFoodByCategoryImpl) then) =
      __$$GetFoodByCategoryImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String categoryId});
}

/// @nodoc
class __$$GetFoodByCategoryImplCopyWithImpl<$Res>
    extends _$FoodEventCopyWithImpl<$Res, _$GetFoodByCategoryImpl>
    implements _$$GetFoodByCategoryImplCopyWith<$Res> {
  __$$GetFoodByCategoryImplCopyWithImpl(_$GetFoodByCategoryImpl _value,
      $Res Function(_$GetFoodByCategoryImpl) _then)
      : super(_value, _then);

  /// Create a copy of FoodEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? categoryId = null,
  }) {
    return _then(_$GetFoodByCategoryImpl(
      null == categoryId
          ? _value.categoryId
          : categoryId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$GetFoodByCategoryImpl implements GetFoodByCategory {
  const _$GetFoodByCategoryImpl(this.categoryId);

  @override
  final String categoryId;

  @override
  String toString() {
    return 'FoodEvent.getFoodByCategory(categoryId: $categoryId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetFoodByCategoryImpl &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, categoryId);

  /// Create a copy of FoodEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetFoodByCategoryImplCopyWith<_$GetFoodByCategoryImpl> get copyWith =>
      __$$GetFoodByCategoryImplCopyWithImpl<_$GetFoodByCategoryImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() fetchFood,
    required TResult Function() loadMoreFood,
    required TResult Function() refreshFood,
    required TResult Function(String query) searchFood,
    required TResult Function(String categoryId) getFoodByCategory,
  }) {
    return getFoodByCategory(categoryId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? fetchFood,
    TResult? Function()? loadMoreFood,
    TResult? Function()? refreshFood,
    TResult? Function(String query)? searchFood,
    TResult? Function(String categoryId)? getFoodByCategory,
  }) {
    return getFoodByCategory?.call(categoryId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? fetchFood,
    TResult Function()? loadMoreFood,
    TResult Function()? refreshFood,
    TResult Function(String query)? searchFood,
    TResult Function(String categoryId)? getFoodByCategory,
    required TResult orElse(),
  }) {
    if (getFoodByCategory != null) {
      return getFoodByCategory(categoryId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(FetchFood value) fetchFood,
    required TResult Function(LoadMoreFood value) loadMoreFood,
    required TResult Function(RefreshFood value) refreshFood,
    required TResult Function(SearchFood value) searchFood,
    required TResult Function(GetFoodByCategory value) getFoodByCategory,
  }) {
    return getFoodByCategory(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(FetchFood value)? fetchFood,
    TResult? Function(LoadMoreFood value)? loadMoreFood,
    TResult? Function(RefreshFood value)? refreshFood,
    TResult? Function(SearchFood value)? searchFood,
    TResult? Function(GetFoodByCategory value)? getFoodByCategory,
  }) {
    return getFoodByCategory?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(FetchFood value)? fetchFood,
    TResult Function(LoadMoreFood value)? loadMoreFood,
    TResult Function(RefreshFood value)? refreshFood,
    TResult Function(SearchFood value)? searchFood,
    TResult Function(GetFoodByCategory value)? getFoodByCategory,
    required TResult orElse(),
  }) {
    if (getFoodByCategory != null) {
      return getFoodByCategory(this);
    }
    return orElse();
  }
}

abstract class GetFoodByCategory implements FoodEvent {
  const factory GetFoodByCategory(final String categoryId) =
      _$GetFoodByCategoryImpl;

  String get categoryId;

  /// Create a copy of FoodEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetFoodByCategoryImplCopyWith<_$GetFoodByCategoryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$FoodState {
  List<Food> get foods => throw _privateConstructorUsedError;
  bool get isLoading => throw _privateConstructorUsedError;
  bool get isLoadingMore => throw _privateConstructorUsedError;
  bool get hasError => throw _privateConstructorUsedError;
  String get errorMessage => throw _privateConstructorUsedError;

  /// Create a copy of FoodState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FoodStateCopyWith<FoodState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FoodStateCopyWith<$Res> {
  factory $FoodStateCopyWith(FoodState value, $Res Function(FoodState) then) =
      _$FoodStateCopyWithImpl<$Res, FoodState>;
  @useResult
  $Res call(
      {List<Food> foods,
      bool isLoading,
      bool isLoadingMore,
      bool hasError,
      String errorMessage});
}

/// @nodoc
class _$FoodStateCopyWithImpl<$Res, $Val extends FoodState>
    implements $FoodStateCopyWith<$Res> {
  _$FoodStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FoodState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? foods = null,
    Object? isLoading = null,
    Object? isLoadingMore = null,
    Object? hasError = null,
    Object? errorMessage = null,
  }) {
    return _then(_value.copyWith(
      foods: null == foods
          ? _value.foods
          : foods // ignore: cast_nullable_to_non_nullable
              as List<Food>,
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
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FoodStateImplCopyWith<$Res>
    implements $FoodStateCopyWith<$Res> {
  factory _$$FoodStateImplCopyWith(
          _$FoodStateImpl value, $Res Function(_$FoodStateImpl) then) =
      __$$FoodStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<Food> foods,
      bool isLoading,
      bool isLoadingMore,
      bool hasError,
      String errorMessage});
}

/// @nodoc
class __$$FoodStateImplCopyWithImpl<$Res>
    extends _$FoodStateCopyWithImpl<$Res, _$FoodStateImpl>
    implements _$$FoodStateImplCopyWith<$Res> {
  __$$FoodStateImplCopyWithImpl(
      _$FoodStateImpl _value, $Res Function(_$FoodStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of FoodState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? foods = null,
    Object? isLoading = null,
    Object? isLoadingMore = null,
    Object? hasError = null,
    Object? errorMessage = null,
  }) {
    return _then(_$FoodStateImpl(
      foods: null == foods
          ? _value._foods
          : foods // ignore: cast_nullable_to_non_nullable
              as List<Food>,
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
    ));
  }
}

/// @nodoc

class _$FoodStateImpl implements _FoodState {
  const _$FoodStateImpl(
      {final List<Food> foods = const [],
      this.isLoading = true,
      this.isLoadingMore = false,
      this.hasError = false,
      this.errorMessage = ''})
      : _foods = foods;

  final List<Food> _foods;
  @override
  @JsonKey()
  List<Food> get foods {
    if (_foods is EqualUnmodifiableListView) return _foods;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_foods);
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
  String toString() {
    return 'FoodState(foods: $foods, isLoading: $isLoading, isLoadingMore: $isLoadingMore, hasError: $hasError, errorMessage: $errorMessage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FoodStateImpl &&
            const DeepCollectionEquality().equals(other._foods, _foods) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isLoadingMore, isLoadingMore) ||
                other.isLoadingMore == isLoadingMore) &&
            (identical(other.hasError, hasError) ||
                other.hasError == hasError) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_foods),
      isLoading,
      isLoadingMore,
      hasError,
      errorMessage);

  /// Create a copy of FoodState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FoodStateImplCopyWith<_$FoodStateImpl> get copyWith =>
      __$$FoodStateImplCopyWithImpl<_$FoodStateImpl>(this, _$identity);
}

abstract class _FoodState implements FoodState {
  const factory _FoodState(
      {final List<Food> foods,
      final bool isLoading,
      final bool isLoadingMore,
      final bool hasError,
      final String errorMessage}) = _$FoodStateImpl;

  @override
  List<Food> get foods;
  @override
  bool get isLoading;
  @override
  bool get isLoadingMore;
  @override
  bool get hasError;
  @override
  String get errorMessage;

  /// Create a copy of FoodState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FoodStateImplCopyWith<_$FoodStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
