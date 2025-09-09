// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'table_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$TableEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int? page, int? limit) fetchTables,
    required TResult Function() loadMoreTables,
    required TResult Function(int? limit) refreshTables,
    required TResult Function(int? page, int? limit) fetchAvailableTables,
    required TResult Function(String tableId) getTableById,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int? page, int? limit)? fetchTables,
    TResult? Function()? loadMoreTables,
    TResult? Function(int? limit)? refreshTables,
    TResult? Function(int? page, int? limit)? fetchAvailableTables,
    TResult? Function(String tableId)? getTableById,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int? page, int? limit)? fetchTables,
    TResult Function()? loadMoreTables,
    TResult Function(int? limit)? refreshTables,
    TResult Function(int? page, int? limit)? fetchAvailableTables,
    TResult Function(String tableId)? getTableById,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(FetchTables value) fetchTables,
    required TResult Function(LoadMoreTables value) loadMoreTables,
    required TResult Function(RefreshTables value) refreshTables,
    required TResult Function(FetchAvailableTables value) fetchAvailableTables,
    required TResult Function(GetTableById value) getTableById,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(FetchTables value)? fetchTables,
    TResult? Function(LoadMoreTables value)? loadMoreTables,
    TResult? Function(RefreshTables value)? refreshTables,
    TResult? Function(FetchAvailableTables value)? fetchAvailableTables,
    TResult? Function(GetTableById value)? getTableById,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(FetchTables value)? fetchTables,
    TResult Function(LoadMoreTables value)? loadMoreTables,
    TResult Function(RefreshTables value)? refreshTables,
    TResult Function(FetchAvailableTables value)? fetchAvailableTables,
    TResult Function(GetTableById value)? getTableById,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TableEventCopyWith<$Res> {
  factory $TableEventCopyWith(
          TableEvent value, $Res Function(TableEvent) then) =
      _$TableEventCopyWithImpl<$Res, TableEvent>;
}

/// @nodoc
class _$TableEventCopyWithImpl<$Res, $Val extends TableEvent>
    implements $TableEventCopyWith<$Res> {
  _$TableEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TableEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$FetchTablesImplCopyWith<$Res> {
  factory _$$FetchTablesImplCopyWith(
          _$FetchTablesImpl value, $Res Function(_$FetchTablesImpl) then) =
      __$$FetchTablesImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int? page, int? limit});
}

/// @nodoc
class __$$FetchTablesImplCopyWithImpl<$Res>
    extends _$TableEventCopyWithImpl<$Res, _$FetchTablesImpl>
    implements _$$FetchTablesImplCopyWith<$Res> {
  __$$FetchTablesImplCopyWithImpl(
      _$FetchTablesImpl _value, $Res Function(_$FetchTablesImpl) _then)
      : super(_value, _then);

  /// Create a copy of TableEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? page = freezed,
    Object? limit = freezed,
  }) {
    return _then(_$FetchTablesImpl(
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

class _$FetchTablesImpl implements FetchTables {
  const _$FetchTablesImpl({this.page, this.limit});

  @override
  final int? page;
  @override
  final int? limit;

  @override
  String toString() {
    return 'TableEvent.fetchTables(page: $page, limit: $limit)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FetchTablesImpl &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.limit, limit) || other.limit == limit));
  }

  @override
  int get hashCode => Object.hash(runtimeType, page, limit);

  /// Create a copy of TableEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FetchTablesImplCopyWith<_$FetchTablesImpl> get copyWith =>
      __$$FetchTablesImplCopyWithImpl<_$FetchTablesImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int? page, int? limit) fetchTables,
    required TResult Function() loadMoreTables,
    required TResult Function(int? limit) refreshTables,
    required TResult Function(int? page, int? limit) fetchAvailableTables,
    required TResult Function(String tableId) getTableById,
  }) {
    return fetchTables(page, limit);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int? page, int? limit)? fetchTables,
    TResult? Function()? loadMoreTables,
    TResult? Function(int? limit)? refreshTables,
    TResult? Function(int? page, int? limit)? fetchAvailableTables,
    TResult? Function(String tableId)? getTableById,
  }) {
    return fetchTables?.call(page, limit);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int? page, int? limit)? fetchTables,
    TResult Function()? loadMoreTables,
    TResult Function(int? limit)? refreshTables,
    TResult Function(int? page, int? limit)? fetchAvailableTables,
    TResult Function(String tableId)? getTableById,
    required TResult orElse(),
  }) {
    if (fetchTables != null) {
      return fetchTables(page, limit);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(FetchTables value) fetchTables,
    required TResult Function(LoadMoreTables value) loadMoreTables,
    required TResult Function(RefreshTables value) refreshTables,
    required TResult Function(FetchAvailableTables value) fetchAvailableTables,
    required TResult Function(GetTableById value) getTableById,
  }) {
    return fetchTables(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(FetchTables value)? fetchTables,
    TResult? Function(LoadMoreTables value)? loadMoreTables,
    TResult? Function(RefreshTables value)? refreshTables,
    TResult? Function(FetchAvailableTables value)? fetchAvailableTables,
    TResult? Function(GetTableById value)? getTableById,
  }) {
    return fetchTables?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(FetchTables value)? fetchTables,
    TResult Function(LoadMoreTables value)? loadMoreTables,
    TResult Function(RefreshTables value)? refreshTables,
    TResult Function(FetchAvailableTables value)? fetchAvailableTables,
    TResult Function(GetTableById value)? getTableById,
    required TResult orElse(),
  }) {
    if (fetchTables != null) {
      return fetchTables(this);
    }
    return orElse();
  }
}

abstract class FetchTables implements TableEvent {
  const factory FetchTables({final int? page, final int? limit}) =
      _$FetchTablesImpl;

  int? get page;
  int? get limit;

  /// Create a copy of TableEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FetchTablesImplCopyWith<_$FetchTablesImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$LoadMoreTablesImplCopyWith<$Res> {
  factory _$$LoadMoreTablesImplCopyWith(_$LoadMoreTablesImpl value,
          $Res Function(_$LoadMoreTablesImpl) then) =
      __$$LoadMoreTablesImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadMoreTablesImplCopyWithImpl<$Res>
    extends _$TableEventCopyWithImpl<$Res, _$LoadMoreTablesImpl>
    implements _$$LoadMoreTablesImplCopyWith<$Res> {
  __$$LoadMoreTablesImplCopyWithImpl(
      _$LoadMoreTablesImpl _value, $Res Function(_$LoadMoreTablesImpl) _then)
      : super(_value, _then);

  /// Create a copy of TableEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LoadMoreTablesImpl implements LoadMoreTables {
  const _$LoadMoreTablesImpl();

  @override
  String toString() {
    return 'TableEvent.loadMoreTables()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LoadMoreTablesImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int? page, int? limit) fetchTables,
    required TResult Function() loadMoreTables,
    required TResult Function(int? limit) refreshTables,
    required TResult Function(int? page, int? limit) fetchAvailableTables,
    required TResult Function(String tableId) getTableById,
  }) {
    return loadMoreTables();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int? page, int? limit)? fetchTables,
    TResult? Function()? loadMoreTables,
    TResult? Function(int? limit)? refreshTables,
    TResult? Function(int? page, int? limit)? fetchAvailableTables,
    TResult? Function(String tableId)? getTableById,
  }) {
    return loadMoreTables?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int? page, int? limit)? fetchTables,
    TResult Function()? loadMoreTables,
    TResult Function(int? limit)? refreshTables,
    TResult Function(int? page, int? limit)? fetchAvailableTables,
    TResult Function(String tableId)? getTableById,
    required TResult orElse(),
  }) {
    if (loadMoreTables != null) {
      return loadMoreTables();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(FetchTables value) fetchTables,
    required TResult Function(LoadMoreTables value) loadMoreTables,
    required TResult Function(RefreshTables value) refreshTables,
    required TResult Function(FetchAvailableTables value) fetchAvailableTables,
    required TResult Function(GetTableById value) getTableById,
  }) {
    return loadMoreTables(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(FetchTables value)? fetchTables,
    TResult? Function(LoadMoreTables value)? loadMoreTables,
    TResult? Function(RefreshTables value)? refreshTables,
    TResult? Function(FetchAvailableTables value)? fetchAvailableTables,
    TResult? Function(GetTableById value)? getTableById,
  }) {
    return loadMoreTables?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(FetchTables value)? fetchTables,
    TResult Function(LoadMoreTables value)? loadMoreTables,
    TResult Function(RefreshTables value)? refreshTables,
    TResult Function(FetchAvailableTables value)? fetchAvailableTables,
    TResult Function(GetTableById value)? getTableById,
    required TResult orElse(),
  }) {
    if (loadMoreTables != null) {
      return loadMoreTables(this);
    }
    return orElse();
  }
}

abstract class LoadMoreTables implements TableEvent {
  const factory LoadMoreTables() = _$LoadMoreTablesImpl;
}

/// @nodoc
abstract class _$$RefreshTablesImplCopyWith<$Res> {
  factory _$$RefreshTablesImplCopyWith(
          _$RefreshTablesImpl value, $Res Function(_$RefreshTablesImpl) then) =
      __$$RefreshTablesImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int? limit});
}

/// @nodoc
class __$$RefreshTablesImplCopyWithImpl<$Res>
    extends _$TableEventCopyWithImpl<$Res, _$RefreshTablesImpl>
    implements _$$RefreshTablesImplCopyWith<$Res> {
  __$$RefreshTablesImplCopyWithImpl(
      _$RefreshTablesImpl _value, $Res Function(_$RefreshTablesImpl) _then)
      : super(_value, _then);

  /// Create a copy of TableEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? limit = freezed,
  }) {
    return _then(_$RefreshTablesImpl(
      limit: freezed == limit
          ? _value.limit
          : limit // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class _$RefreshTablesImpl implements RefreshTables {
  const _$RefreshTablesImpl({this.limit});

  @override
  final int? limit;

  @override
  String toString() {
    return 'TableEvent.refreshTables(limit: $limit)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RefreshTablesImpl &&
            (identical(other.limit, limit) || other.limit == limit));
  }

  @override
  int get hashCode => Object.hash(runtimeType, limit);

  /// Create a copy of TableEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RefreshTablesImplCopyWith<_$RefreshTablesImpl> get copyWith =>
      __$$RefreshTablesImplCopyWithImpl<_$RefreshTablesImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int? page, int? limit) fetchTables,
    required TResult Function() loadMoreTables,
    required TResult Function(int? limit) refreshTables,
    required TResult Function(int? page, int? limit) fetchAvailableTables,
    required TResult Function(String tableId) getTableById,
  }) {
    return refreshTables(limit);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int? page, int? limit)? fetchTables,
    TResult? Function()? loadMoreTables,
    TResult? Function(int? limit)? refreshTables,
    TResult? Function(int? page, int? limit)? fetchAvailableTables,
    TResult? Function(String tableId)? getTableById,
  }) {
    return refreshTables?.call(limit);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int? page, int? limit)? fetchTables,
    TResult Function()? loadMoreTables,
    TResult Function(int? limit)? refreshTables,
    TResult Function(int? page, int? limit)? fetchAvailableTables,
    TResult Function(String tableId)? getTableById,
    required TResult orElse(),
  }) {
    if (refreshTables != null) {
      return refreshTables(limit);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(FetchTables value) fetchTables,
    required TResult Function(LoadMoreTables value) loadMoreTables,
    required TResult Function(RefreshTables value) refreshTables,
    required TResult Function(FetchAvailableTables value) fetchAvailableTables,
    required TResult Function(GetTableById value) getTableById,
  }) {
    return refreshTables(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(FetchTables value)? fetchTables,
    TResult? Function(LoadMoreTables value)? loadMoreTables,
    TResult? Function(RefreshTables value)? refreshTables,
    TResult? Function(FetchAvailableTables value)? fetchAvailableTables,
    TResult? Function(GetTableById value)? getTableById,
  }) {
    return refreshTables?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(FetchTables value)? fetchTables,
    TResult Function(LoadMoreTables value)? loadMoreTables,
    TResult Function(RefreshTables value)? refreshTables,
    TResult Function(FetchAvailableTables value)? fetchAvailableTables,
    TResult Function(GetTableById value)? getTableById,
    required TResult orElse(),
  }) {
    if (refreshTables != null) {
      return refreshTables(this);
    }
    return orElse();
  }
}

abstract class RefreshTables implements TableEvent {
  const factory RefreshTables({final int? limit}) = _$RefreshTablesImpl;

  int? get limit;

  /// Create a copy of TableEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RefreshTablesImplCopyWith<_$RefreshTablesImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$FetchAvailableTablesImplCopyWith<$Res> {
  factory _$$FetchAvailableTablesImplCopyWith(_$FetchAvailableTablesImpl value,
          $Res Function(_$FetchAvailableTablesImpl) then) =
      __$$FetchAvailableTablesImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int? page, int? limit});
}

/// @nodoc
class __$$FetchAvailableTablesImplCopyWithImpl<$Res>
    extends _$TableEventCopyWithImpl<$Res, _$FetchAvailableTablesImpl>
    implements _$$FetchAvailableTablesImplCopyWith<$Res> {
  __$$FetchAvailableTablesImplCopyWithImpl(_$FetchAvailableTablesImpl _value,
      $Res Function(_$FetchAvailableTablesImpl) _then)
      : super(_value, _then);

  /// Create a copy of TableEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? page = freezed,
    Object? limit = freezed,
  }) {
    return _then(_$FetchAvailableTablesImpl(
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

class _$FetchAvailableTablesImpl implements FetchAvailableTables {
  const _$FetchAvailableTablesImpl({this.page, this.limit});

  @override
  final int? page;
  @override
  final int? limit;

  @override
  String toString() {
    return 'TableEvent.fetchAvailableTables(page: $page, limit: $limit)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FetchAvailableTablesImpl &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.limit, limit) || other.limit == limit));
  }

  @override
  int get hashCode => Object.hash(runtimeType, page, limit);

  /// Create a copy of TableEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FetchAvailableTablesImplCopyWith<_$FetchAvailableTablesImpl>
      get copyWith =>
          __$$FetchAvailableTablesImplCopyWithImpl<_$FetchAvailableTablesImpl>(
              this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int? page, int? limit) fetchTables,
    required TResult Function() loadMoreTables,
    required TResult Function(int? limit) refreshTables,
    required TResult Function(int? page, int? limit) fetchAvailableTables,
    required TResult Function(String tableId) getTableById,
  }) {
    return fetchAvailableTables(page, limit);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int? page, int? limit)? fetchTables,
    TResult? Function()? loadMoreTables,
    TResult? Function(int? limit)? refreshTables,
    TResult? Function(int? page, int? limit)? fetchAvailableTables,
    TResult? Function(String tableId)? getTableById,
  }) {
    return fetchAvailableTables?.call(page, limit);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int? page, int? limit)? fetchTables,
    TResult Function()? loadMoreTables,
    TResult Function(int? limit)? refreshTables,
    TResult Function(int? page, int? limit)? fetchAvailableTables,
    TResult Function(String tableId)? getTableById,
    required TResult orElse(),
  }) {
    if (fetchAvailableTables != null) {
      return fetchAvailableTables(page, limit);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(FetchTables value) fetchTables,
    required TResult Function(LoadMoreTables value) loadMoreTables,
    required TResult Function(RefreshTables value) refreshTables,
    required TResult Function(FetchAvailableTables value) fetchAvailableTables,
    required TResult Function(GetTableById value) getTableById,
  }) {
    return fetchAvailableTables(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(FetchTables value)? fetchTables,
    TResult? Function(LoadMoreTables value)? loadMoreTables,
    TResult? Function(RefreshTables value)? refreshTables,
    TResult? Function(FetchAvailableTables value)? fetchAvailableTables,
    TResult? Function(GetTableById value)? getTableById,
  }) {
    return fetchAvailableTables?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(FetchTables value)? fetchTables,
    TResult Function(LoadMoreTables value)? loadMoreTables,
    TResult Function(RefreshTables value)? refreshTables,
    TResult Function(FetchAvailableTables value)? fetchAvailableTables,
    TResult Function(GetTableById value)? getTableById,
    required TResult orElse(),
  }) {
    if (fetchAvailableTables != null) {
      return fetchAvailableTables(this);
    }
    return orElse();
  }
}

abstract class FetchAvailableTables implements TableEvent {
  const factory FetchAvailableTables({final int? page, final int? limit}) =
      _$FetchAvailableTablesImpl;

  int? get page;
  int? get limit;

  /// Create a copy of TableEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FetchAvailableTablesImplCopyWith<_$FetchAvailableTablesImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$GetTableByIdImplCopyWith<$Res> {
  factory _$$GetTableByIdImplCopyWith(
          _$GetTableByIdImpl value, $Res Function(_$GetTableByIdImpl) then) =
      __$$GetTableByIdImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String tableId});
}

/// @nodoc
class __$$GetTableByIdImplCopyWithImpl<$Res>
    extends _$TableEventCopyWithImpl<$Res, _$GetTableByIdImpl>
    implements _$$GetTableByIdImplCopyWith<$Res> {
  __$$GetTableByIdImplCopyWithImpl(
      _$GetTableByIdImpl _value, $Res Function(_$GetTableByIdImpl) _then)
      : super(_value, _then);

  /// Create a copy of TableEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tableId = null,
  }) {
    return _then(_$GetTableByIdImpl(
      null == tableId
          ? _value.tableId
          : tableId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$GetTableByIdImpl implements GetTableById {
  const _$GetTableByIdImpl(this.tableId);

  @override
  final String tableId;

  @override
  String toString() {
    return 'TableEvent.getTableById(tableId: $tableId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetTableByIdImpl &&
            (identical(other.tableId, tableId) || other.tableId == tableId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, tableId);

  /// Create a copy of TableEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetTableByIdImplCopyWith<_$GetTableByIdImpl> get copyWith =>
      __$$GetTableByIdImplCopyWithImpl<_$GetTableByIdImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int? page, int? limit) fetchTables,
    required TResult Function() loadMoreTables,
    required TResult Function(int? limit) refreshTables,
    required TResult Function(int? page, int? limit) fetchAvailableTables,
    required TResult Function(String tableId) getTableById,
  }) {
    return getTableById(tableId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int? page, int? limit)? fetchTables,
    TResult? Function()? loadMoreTables,
    TResult? Function(int? limit)? refreshTables,
    TResult? Function(int? page, int? limit)? fetchAvailableTables,
    TResult? Function(String tableId)? getTableById,
  }) {
    return getTableById?.call(tableId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int? page, int? limit)? fetchTables,
    TResult Function()? loadMoreTables,
    TResult Function(int? limit)? refreshTables,
    TResult Function(int? page, int? limit)? fetchAvailableTables,
    TResult Function(String tableId)? getTableById,
    required TResult orElse(),
  }) {
    if (getTableById != null) {
      return getTableById(tableId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(FetchTables value) fetchTables,
    required TResult Function(LoadMoreTables value) loadMoreTables,
    required TResult Function(RefreshTables value) refreshTables,
    required TResult Function(FetchAvailableTables value) fetchAvailableTables,
    required TResult Function(GetTableById value) getTableById,
  }) {
    return getTableById(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(FetchTables value)? fetchTables,
    TResult? Function(LoadMoreTables value)? loadMoreTables,
    TResult? Function(RefreshTables value)? refreshTables,
    TResult? Function(FetchAvailableTables value)? fetchAvailableTables,
    TResult? Function(GetTableById value)? getTableById,
  }) {
    return getTableById?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(FetchTables value)? fetchTables,
    TResult Function(LoadMoreTables value)? loadMoreTables,
    TResult Function(RefreshTables value)? refreshTables,
    TResult Function(FetchAvailableTables value)? fetchAvailableTables,
    TResult Function(GetTableById value)? getTableById,
    required TResult orElse(),
  }) {
    if (getTableById != null) {
      return getTableById(this);
    }
    return orElse();
  }
}

abstract class GetTableById implements TableEvent {
  const factory GetTableById(final String tableId) = _$GetTableByIdImpl;

  String get tableId;

  /// Create a copy of TableEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetTableByIdImplCopyWith<_$GetTableByIdImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$TableState {
  List<TableEntity> get tables => throw _privateConstructorUsedError;
  TableEntity? get selectedTable => throw _privateConstructorUsedError;
  bool get isLoading => throw _privateConstructorUsedError;
  bool get isLoadingMore => throw _privateConstructorUsedError;
  bool get hasError => throw _privateConstructorUsedError;
  String get errorMessage => throw _privateConstructorUsedError;
  TablesPagination? get pagination => throw _privateConstructorUsedError;
  int get currentPage => throw _privateConstructorUsedError;
  int get pageSize => throw _privateConstructorUsedError;
  bool get hasReachedMax => throw _privateConstructorUsedError;
  bool get availableOnly => throw _privateConstructorUsedError;

  /// Create a copy of TableState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TableStateCopyWith<TableState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TableStateCopyWith<$Res> {
  factory $TableStateCopyWith(
          TableState value, $Res Function(TableState) then) =
      _$TableStateCopyWithImpl<$Res, TableState>;
  @useResult
  $Res call(
      {List<TableEntity> tables,
      TableEntity? selectedTable,
      bool isLoading,
      bool isLoadingMore,
      bool hasError,
      String errorMessage,
      TablesPagination? pagination,
      int currentPage,
      int pageSize,
      bool hasReachedMax,
      bool availableOnly});

  $TableEntityCopyWith<$Res>? get selectedTable;
  $TablesPaginationCopyWith<$Res>? get pagination;
}

/// @nodoc
class _$TableStateCopyWithImpl<$Res, $Val extends TableState>
    implements $TableStateCopyWith<$Res> {
  _$TableStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TableState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tables = null,
    Object? selectedTable = freezed,
    Object? isLoading = null,
    Object? isLoadingMore = null,
    Object? hasError = null,
    Object? errorMessage = null,
    Object? pagination = freezed,
    Object? currentPage = null,
    Object? pageSize = null,
    Object? hasReachedMax = null,
    Object? availableOnly = null,
  }) {
    return _then(_value.copyWith(
      tables: null == tables
          ? _value.tables
          : tables // ignore: cast_nullable_to_non_nullable
              as List<TableEntity>,
      selectedTable: freezed == selectedTable
          ? _value.selectedTable
          : selectedTable // ignore: cast_nullable_to_non_nullable
              as TableEntity?,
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
              as TablesPagination?,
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
      availableOnly: null == availableOnly
          ? _value.availableOnly
          : availableOnly // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }

  /// Create a copy of TableState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TableEntityCopyWith<$Res>? get selectedTable {
    if (_value.selectedTable == null) {
      return null;
    }

    return $TableEntityCopyWith<$Res>(_value.selectedTable!, (value) {
      return _then(_value.copyWith(selectedTable: value) as $Val);
    });
  }

  /// Create a copy of TableState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TablesPaginationCopyWith<$Res>? get pagination {
    if (_value.pagination == null) {
      return null;
    }

    return $TablesPaginationCopyWith<$Res>(_value.pagination!, (value) {
      return _then(_value.copyWith(pagination: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$TableStateImplCopyWith<$Res>
    implements $TableStateCopyWith<$Res> {
  factory _$$TableStateImplCopyWith(
          _$TableStateImpl value, $Res Function(_$TableStateImpl) then) =
      __$$TableStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<TableEntity> tables,
      TableEntity? selectedTable,
      bool isLoading,
      bool isLoadingMore,
      bool hasError,
      String errorMessage,
      TablesPagination? pagination,
      int currentPage,
      int pageSize,
      bool hasReachedMax,
      bool availableOnly});

  @override
  $TableEntityCopyWith<$Res>? get selectedTable;
  @override
  $TablesPaginationCopyWith<$Res>? get pagination;
}

/// @nodoc
class __$$TableStateImplCopyWithImpl<$Res>
    extends _$TableStateCopyWithImpl<$Res, _$TableStateImpl>
    implements _$$TableStateImplCopyWith<$Res> {
  __$$TableStateImplCopyWithImpl(
      _$TableStateImpl _value, $Res Function(_$TableStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of TableState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tables = null,
    Object? selectedTable = freezed,
    Object? isLoading = null,
    Object? isLoadingMore = null,
    Object? hasError = null,
    Object? errorMessage = null,
    Object? pagination = freezed,
    Object? currentPage = null,
    Object? pageSize = null,
    Object? hasReachedMax = null,
    Object? availableOnly = null,
  }) {
    return _then(_$TableStateImpl(
      tables: null == tables
          ? _value._tables
          : tables // ignore: cast_nullable_to_non_nullable
              as List<TableEntity>,
      selectedTable: freezed == selectedTable
          ? _value.selectedTable
          : selectedTable // ignore: cast_nullable_to_non_nullable
              as TableEntity?,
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
              as TablesPagination?,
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
      availableOnly: null == availableOnly
          ? _value.availableOnly
          : availableOnly // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$TableStateImpl implements _TableState {
  const _$TableStateImpl(
      {final List<TableEntity> tables = const [],
      this.selectedTable,
      this.isLoading = false,
      this.isLoadingMore = false,
      this.hasError = false,
      this.errorMessage = '',
      this.pagination,
      this.currentPage = 1,
      this.pageSize = 5,
      this.hasReachedMax = false,
      this.availableOnly = false})
      : _tables = tables;

  final List<TableEntity> _tables;
  @override
  @JsonKey()
  List<TableEntity> get tables {
    if (_tables is EqualUnmodifiableListView) return _tables;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tables);
  }

  @override
  final TableEntity? selectedTable;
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
  final TablesPagination? pagination;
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
  @JsonKey()
  final bool availableOnly;

  @override
  String toString() {
    return 'TableState(tables: $tables, selectedTable: $selectedTable, isLoading: $isLoading, isLoadingMore: $isLoadingMore, hasError: $hasError, errorMessage: $errorMessage, pagination: $pagination, currentPage: $currentPage, pageSize: $pageSize, hasReachedMax: $hasReachedMax, availableOnly: $availableOnly)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TableStateImpl &&
            const DeepCollectionEquality().equals(other._tables, _tables) &&
            (identical(other.selectedTable, selectedTable) ||
                other.selectedTable == selectedTable) &&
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
            (identical(other.availableOnly, availableOnly) ||
                other.availableOnly == availableOnly));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_tables),
      selectedTable,
      isLoading,
      isLoadingMore,
      hasError,
      errorMessage,
      pagination,
      currentPage,
      pageSize,
      hasReachedMax,
      availableOnly);

  /// Create a copy of TableState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TableStateImplCopyWith<_$TableStateImpl> get copyWith =>
      __$$TableStateImplCopyWithImpl<_$TableStateImpl>(this, _$identity);
}

abstract class _TableState implements TableState {
  const factory _TableState(
      {final List<TableEntity> tables,
      final TableEntity? selectedTable,
      final bool isLoading,
      final bool isLoadingMore,
      final bool hasError,
      final String errorMessage,
      final TablesPagination? pagination,
      final int currentPage,
      final int pageSize,
      final bool hasReachedMax,
      final bool availableOnly}) = _$TableStateImpl;

  @override
  List<TableEntity> get tables;
  @override
  TableEntity? get selectedTable;
  @override
  bool get isLoading;
  @override
  bool get isLoadingMore;
  @override
  bool get hasError;
  @override
  String get errorMessage;
  @override
  TablesPagination? get pagination;
  @override
  int get currentPage;
  @override
  int get pageSize;
  @override
  bool get hasReachedMax;
  @override
  bool get availableOnly;

  /// Create a copy of TableState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TableStateImplCopyWith<_$TableStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
