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
    required TResult Function(int? page, int? limit) fetchFood,
    required TResult Function() loadMoreFood,
    required TResult Function(int? limit) refreshFood,
    required TResult Function(String query, int? page, int? limit) searchFood,
    required TResult Function(String categoryId, int? page, int? limit)
        getFoodByCategory,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int? page, int? limit)? fetchFood,
    TResult? Function()? loadMoreFood,
    TResult? Function(int? limit)? refreshFood,
    TResult? Function(String query, int? page, int? limit)? searchFood,
    TResult? Function(String categoryId, int? page, int? limit)?
        getFoodByCategory,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int? page, int? limit)? fetchFood,
    TResult Function()? loadMoreFood,
    TResult Function(int? limit)? refreshFood,
    TResult Function(String query, int? page, int? limit)? searchFood,
    TResult Function(String categoryId, int? page, int? limit)?
        getFoodByCategory,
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
  @useResult
  $Res call({int? page, int? limit});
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
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? page = freezed,
    Object? limit = freezed,
  }) {
    return _then(_$FetchFoodImpl(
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

class _$FetchFoodImpl implements FetchFood {
  const _$FetchFoodImpl({this.page, this.limit});

  @override
  final int? page;
  @override
  final int? limit;

  @override
  String toString() {
    return 'FoodEvent.fetchFood(page: $page, limit: $limit)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FetchFoodImpl &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.limit, limit) || other.limit == limit));
  }

  @override
  int get hashCode => Object.hash(runtimeType, page, limit);

  /// Create a copy of FoodEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FetchFoodImplCopyWith<_$FetchFoodImpl> get copyWith =>
      __$$FetchFoodImplCopyWithImpl<_$FetchFoodImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int? page, int? limit) fetchFood,
    required TResult Function() loadMoreFood,
    required TResult Function(int? limit) refreshFood,
    required TResult Function(String query, int? page, int? limit) searchFood,
    required TResult Function(String categoryId, int? page, int? limit)
        getFoodByCategory,
  }) {
    return fetchFood(page, limit);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int? page, int? limit)? fetchFood,
    TResult? Function()? loadMoreFood,
    TResult? Function(int? limit)? refreshFood,
    TResult? Function(String query, int? page, int? limit)? searchFood,
    TResult? Function(String categoryId, int? page, int? limit)?
        getFoodByCategory,
  }) {
    return fetchFood?.call(page, limit);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int? page, int? limit)? fetchFood,
    TResult Function()? loadMoreFood,
    TResult Function(int? limit)? refreshFood,
    TResult Function(String query, int? page, int? limit)? searchFood,
    TResult Function(String categoryId, int? page, int? limit)?
        getFoodByCategory,
    required TResult orElse(),
  }) {
    if (fetchFood != null) {
      return fetchFood(page, limit);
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
  const factory FetchFood({final int? page, final int? limit}) =
      _$FetchFoodImpl;

  int? get page;
  int? get limit;

  /// Create a copy of FoodEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FetchFoodImplCopyWith<_$FetchFoodImpl> get copyWith =>
      throw _privateConstructorUsedError;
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
    required TResult Function(int? page, int? limit) fetchFood,
    required TResult Function() loadMoreFood,
    required TResult Function(int? limit) refreshFood,
    required TResult Function(String query, int? page, int? limit) searchFood,
    required TResult Function(String categoryId, int? page, int? limit)
        getFoodByCategory,
  }) {
    return loadMoreFood();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int? page, int? limit)? fetchFood,
    TResult? Function()? loadMoreFood,
    TResult? Function(int? limit)? refreshFood,
    TResult? Function(String query, int? page, int? limit)? searchFood,
    TResult? Function(String categoryId, int? page, int? limit)?
        getFoodByCategory,
  }) {
    return loadMoreFood?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int? page, int? limit)? fetchFood,
    TResult Function()? loadMoreFood,
    TResult Function(int? limit)? refreshFood,
    TResult Function(String query, int? page, int? limit)? searchFood,
    TResult Function(String categoryId, int? page, int? limit)?
        getFoodByCategory,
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
  @useResult
  $Res call({int? limit});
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
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? limit = freezed,
  }) {
    return _then(_$RefreshFoodImpl(
      limit: freezed == limit
          ? _value.limit
          : limit // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class _$RefreshFoodImpl implements RefreshFood {
  const _$RefreshFoodImpl({this.limit});

  @override
  final int? limit;

  @override
  String toString() {
    return 'FoodEvent.refreshFood(limit: $limit)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RefreshFoodImpl &&
            (identical(other.limit, limit) || other.limit == limit));
  }

  @override
  int get hashCode => Object.hash(runtimeType, limit);

  /// Create a copy of FoodEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RefreshFoodImplCopyWith<_$RefreshFoodImpl> get copyWith =>
      __$$RefreshFoodImplCopyWithImpl<_$RefreshFoodImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int? page, int? limit) fetchFood,
    required TResult Function() loadMoreFood,
    required TResult Function(int? limit) refreshFood,
    required TResult Function(String query, int? page, int? limit) searchFood,
    required TResult Function(String categoryId, int? page, int? limit)
        getFoodByCategory,
  }) {
    return refreshFood(limit);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int? page, int? limit)? fetchFood,
    TResult? Function()? loadMoreFood,
    TResult? Function(int? limit)? refreshFood,
    TResult? Function(String query, int? page, int? limit)? searchFood,
    TResult? Function(String categoryId, int? page, int? limit)?
        getFoodByCategory,
  }) {
    return refreshFood?.call(limit);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int? page, int? limit)? fetchFood,
    TResult Function()? loadMoreFood,
    TResult Function(int? limit)? refreshFood,
    TResult Function(String query, int? page, int? limit)? searchFood,
    TResult Function(String categoryId, int? page, int? limit)?
        getFoodByCategory,
    required TResult orElse(),
  }) {
    if (refreshFood != null) {
      return refreshFood(limit);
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
  const factory RefreshFood({final int? limit}) = _$RefreshFoodImpl;

  int? get limit;

  /// Create a copy of FoodEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RefreshFoodImplCopyWith<_$RefreshFoodImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SearchFoodImplCopyWith<$Res> {
  factory _$$SearchFoodImplCopyWith(
          _$SearchFoodImpl value, $Res Function(_$SearchFoodImpl) then) =
      __$$SearchFoodImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String query, int? page, int? limit});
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
    Object? page = freezed,
    Object? limit = freezed,
  }) {
    return _then(_$SearchFoodImpl(
      null == query
          ? _value.query
          : query // ignore: cast_nullable_to_non_nullable
              as String,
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

class _$SearchFoodImpl implements SearchFood {
  const _$SearchFoodImpl(this.query, {this.page, this.limit});

  @override
  final String query;
  @override
  final int? page;
  @override
  final int? limit;

  @override
  String toString() {
    return 'FoodEvent.searchFood(query: $query, page: $page, limit: $limit)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SearchFoodImpl &&
            (identical(other.query, query) || other.query == query) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.limit, limit) || other.limit == limit));
  }

  @override
  int get hashCode => Object.hash(runtimeType, query, page, limit);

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
    required TResult Function(int? page, int? limit) fetchFood,
    required TResult Function() loadMoreFood,
    required TResult Function(int? limit) refreshFood,
    required TResult Function(String query, int? page, int? limit) searchFood,
    required TResult Function(String categoryId, int? page, int? limit)
        getFoodByCategory,
  }) {
    return searchFood(query, page, limit);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int? page, int? limit)? fetchFood,
    TResult? Function()? loadMoreFood,
    TResult? Function(int? limit)? refreshFood,
    TResult? Function(String query, int? page, int? limit)? searchFood,
    TResult? Function(String categoryId, int? page, int? limit)?
        getFoodByCategory,
  }) {
    return searchFood?.call(query, page, limit);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int? page, int? limit)? fetchFood,
    TResult Function()? loadMoreFood,
    TResult Function(int? limit)? refreshFood,
    TResult Function(String query, int? page, int? limit)? searchFood,
    TResult Function(String categoryId, int? page, int? limit)?
        getFoodByCategory,
    required TResult orElse(),
  }) {
    if (searchFood != null) {
      return searchFood(query, page, limit);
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
  const factory SearchFood(final String query,
      {final int? page, final int? limit}) = _$SearchFoodImpl;

  String get query;
  int? get page;
  int? get limit;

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
  $Res call({String categoryId, int? page, int? limit});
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
    Object? page = freezed,
    Object? limit = freezed,
  }) {
    return _then(_$GetFoodByCategoryImpl(
      null == categoryId
          ? _value.categoryId
          : categoryId // ignore: cast_nullable_to_non_nullable
              as String,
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

class _$GetFoodByCategoryImpl implements GetFoodByCategory {
  const _$GetFoodByCategoryImpl(this.categoryId, {this.page, this.limit});

  @override
  final String categoryId;
  @override
  final int? page;
  @override
  final int? limit;

  @override
  String toString() {
    return 'FoodEvent.getFoodByCategory(categoryId: $categoryId, page: $page, limit: $limit)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetFoodByCategoryImpl &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.limit, limit) || other.limit == limit));
  }

  @override
  int get hashCode => Object.hash(runtimeType, categoryId, page, limit);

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
    required TResult Function(int? page, int? limit) fetchFood,
    required TResult Function() loadMoreFood,
    required TResult Function(int? limit) refreshFood,
    required TResult Function(String query, int? page, int? limit) searchFood,
    required TResult Function(String categoryId, int? page, int? limit)
        getFoodByCategory,
  }) {
    return getFoodByCategory(categoryId, page, limit);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int? page, int? limit)? fetchFood,
    TResult? Function()? loadMoreFood,
    TResult? Function(int? limit)? refreshFood,
    TResult? Function(String query, int? page, int? limit)? searchFood,
    TResult? Function(String categoryId, int? page, int? limit)?
        getFoodByCategory,
  }) {
    return getFoodByCategory?.call(categoryId, page, limit);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int? page, int? limit)? fetchFood,
    TResult Function()? loadMoreFood,
    TResult Function(int? limit)? refreshFood,
    TResult Function(String query, int? page, int? limit)? searchFood,
    TResult Function(String categoryId, int? page, int? limit)?
        getFoodByCategory,
    required TResult orElse(),
  }) {
    if (getFoodByCategory != null) {
      return getFoodByCategory(categoryId, page, limit);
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
  const factory GetFoodByCategory(final String categoryId,
      {final int? page, final int? limit}) = _$GetFoodByCategoryImpl;

  String get categoryId;
  int? get page;
  int? get limit;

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
  Pagination? get pagination => throw _privateConstructorUsedError;
  int get currentPage => throw _privateConstructorUsedError;
  int get pageSize => throw _privateConstructorUsedError;
  bool get hasReachedMax => throw _privateConstructorUsedError;
  String? get currentQuery => throw _privateConstructorUsedError;
  String? get currentCategory => throw _privateConstructorUsedError;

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
      String errorMessage,
      Pagination? pagination,
      int currentPage,
      int pageSize,
      bool hasReachedMax,
      String? currentQuery,
      String? currentCategory});

  $PaginationCopyWith<$Res>? get pagination;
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
    Object? pagination = freezed,
    Object? currentPage = null,
    Object? pageSize = null,
    Object? hasReachedMax = null,
    Object? currentQuery = freezed,
    Object? currentCategory = freezed,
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
      pagination: freezed == pagination
          ? _value.pagination
          : pagination // ignore: cast_nullable_to_non_nullable
              as Pagination?,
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
      currentQuery: freezed == currentQuery
          ? _value.currentQuery
          : currentQuery // ignore: cast_nullable_to_non_nullable
              as String?,
      currentCategory: freezed == currentCategory
          ? _value.currentCategory
          : currentCategory // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  /// Create a copy of FoodState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PaginationCopyWith<$Res>? get pagination {
    if (_value.pagination == null) {
      return null;
    }

    return $PaginationCopyWith<$Res>(_value.pagination!, (value) {
      return _then(_value.copyWith(pagination: value) as $Val);
    });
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
      String errorMessage,
      Pagination? pagination,
      int currentPage,
      int pageSize,
      bool hasReachedMax,
      String? currentQuery,
      String? currentCategory});

  @override
  $PaginationCopyWith<$Res>? get pagination;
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
    Object? pagination = freezed,
    Object? currentPage = null,
    Object? pageSize = null,
    Object? hasReachedMax = null,
    Object? currentQuery = freezed,
    Object? currentCategory = freezed,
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
      pagination: freezed == pagination
          ? _value.pagination
          : pagination // ignore: cast_nullable_to_non_nullable
              as Pagination?,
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
      currentQuery: freezed == currentQuery
          ? _value.currentQuery
          : currentQuery // ignore: cast_nullable_to_non_nullable
              as String?,
      currentCategory: freezed == currentCategory
          ? _value.currentCategory
          : currentCategory // ignore: cast_nullable_to_non_nullable
              as String?,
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
      this.errorMessage = '',
      this.pagination,
      this.currentPage = 1,
      this.pageSize = 10,
      this.hasReachedMax = false,
      this.currentQuery,
      this.currentCategory})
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
  final Pagination? pagination;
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
  final String? currentQuery;
  @override
  final String? currentCategory;

  @override
  String toString() {
    return 'FoodState(foods: $foods, isLoading: $isLoading, isLoadingMore: $isLoadingMore, hasError: $hasError, errorMessage: $errorMessage, pagination: $pagination, currentPage: $currentPage, pageSize: $pageSize, hasReachedMax: $hasReachedMax, currentQuery: $currentQuery, currentCategory: $currentCategory)';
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
                other.errorMessage == errorMessage) &&
            (identical(other.pagination, pagination) ||
                other.pagination == pagination) &&
            (identical(other.currentPage, currentPage) ||
                other.currentPage == currentPage) &&
            (identical(other.pageSize, pageSize) ||
                other.pageSize == pageSize) &&
            (identical(other.hasReachedMax, hasReachedMax) ||
                other.hasReachedMax == hasReachedMax) &&
            (identical(other.currentQuery, currentQuery) ||
                other.currentQuery == currentQuery) &&
            (identical(other.currentCategory, currentCategory) ||
                other.currentCategory == currentCategory));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_foods),
      isLoading,
      isLoadingMore,
      hasError,
      errorMessage,
      pagination,
      currentPage,
      pageSize,
      hasReachedMax,
      currentQuery,
      currentCategory);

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
      final String errorMessage,
      final Pagination? pagination,
      final int currentPage,
      final int pageSize,
      final bool hasReachedMax,
      final String? currentQuery,
      final String? currentCategory}) = _$FoodStateImpl;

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
  @override
  Pagination? get pagination;
  @override
  int get currentPage;
  @override
  int get pageSize;
  @override
  bool get hasReachedMax;
  @override
  String? get currentQuery;
  @override
  String? get currentCategory;

  /// Create a copy of FoodState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FoodStateImplCopyWith<_$FoodStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
