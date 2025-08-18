part of 'food_bloc.dart';

@freezed
class FoodState with _$FoodState {
  const factory FoodState({
    @Default([]) List<Food> foods,
    @Default(true) bool isLoading,
    @Default(false) bool isLoadingMore,
    @Default(false) bool hasError,
    @Default('') String errorMessage,
    Pagination? pagination,
    @Default(1) int currentPage,
    @Default(10) int pageSize,
    @Default(false) bool hasReachedMax,
    String? currentQuery,
    String? currentCategory,
  }) = _FoodState;

  factory FoodState.initial() => const FoodState();
}
