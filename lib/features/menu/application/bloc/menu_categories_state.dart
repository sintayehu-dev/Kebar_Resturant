part of 'menu_categories_bloc.dart';

@freezed
class MenuCategoriesState with _$MenuCategoriesState {
  const factory MenuCategoriesState({
    required List<MenuCategory> categories,
    @Default(false) bool isLoading,
    @Default(false) bool isLoadingMore,
    @Default(false) bool hasError,
    @Default(false) bool hasReachedMax,
    @Default(1) int currentPage,
    @Default(10) int pageSize,
    @Default('') String errorMessage,
  }) = _MenuCategoriesState;

  const MenuCategoriesState._();

  factory MenuCategoriesState.initial() => const MenuCategoriesState(categories: []);
}
