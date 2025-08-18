part of 'food_bloc.dart';

@freezed
class FoodEvent with _$FoodEvent {
  const factory FoodEvent.fetchFood() = FetchFood;
  const factory FoodEvent.loadMoreFood() = LoadMoreFood;
  const factory FoodEvent.refreshFood() = RefreshFood;
  const factory FoodEvent.searchFood(String query) = SearchFood;
  const factory FoodEvent.getFoodByCategory(String categoryId) = GetFoodByCategory;
}
