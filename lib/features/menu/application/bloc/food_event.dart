part of 'food_bloc.dart';

@freezed
class FoodEvent with _$FoodEvent {
  const factory FoodEvent.fetchFood({int? page, int? limit}) = FetchFood;
  const factory FoodEvent.loadMoreFood() = LoadMoreFood;
  const factory FoodEvent.refreshFood({int? limit}) = RefreshFood;
  const factory FoodEvent.searchFood(String query, {int? page, int? limit}) = SearchFood;
  const factory FoodEvent.getFoodByCategory(String categoryId, {int? page, int? limit}) = GetFoodByCategory;
}
