part of 'menu_categories_bloc.dart';

@freezed
class MenuCategoriesEvent with _$MenuCategoriesEvent {
  const factory MenuCategoriesEvent.fetchMenuCategories() = FetchMenuCategories;
  const factory MenuCategoriesEvent.loadMoreMenuCategories() = LoadMoreMenuCategories;
  const factory MenuCategoriesEvent.refreshMenuCategories() = RefreshMenuCategories;
}
