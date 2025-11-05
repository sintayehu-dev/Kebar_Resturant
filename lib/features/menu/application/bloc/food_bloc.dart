import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:kebar_restaurant/core/handlers/app_connectivity.dart';
import 'package:kebar_restaurant/features/menu/domain/entities/food.dart';
import 'package:kebar_restaurant/features/menu/domain/repositories/food_repository.dart';
import 'package:kebar_restaurant/core/handlers/network_exceptions.dart';
import 'dart:developer' as developer;

part 'food_event.dart';
part 'food_state.dart';
part 'food_bloc.freezed.dart';

@injectable
class FoodBloc extends Bloc<FoodEvent, FoodState> {
  FoodBloc(this._foodRepository) : super(FoodState.initial()) {
    on<FetchFood>(_onFetchFood);
    on<LoadMoreFood>(_onLoadMoreFood);
    on<RefreshFood>(_onRefreshFood);
    on<SearchFood>(_onSearchFood);
    on<GetFoodByCategory>(_onGetFoodByCategory);
  }

  final FoodRepository _foodRepository;

  Future<void> _onFetchFood(
    FetchFood event,
    Emitter<FoodState> emit,
  ) async {
    developer.log('Starting fetch food', name: 'FoodBloc');
    final connected = await AppConnectivity.connectivity();

    if (!connected) {
      developer.log('No internet connection', name: 'FoodBloc');
      emit(state.copyWith(
        hasError: true,
        isLoading: false,
        errorMessage: 'No internet connection. Please check your network.',
      ));
      return;
    }

    final int page = event.page ?? 1;
    final int limit = event.limit ?? state.pageSize;

    developer.log('Setting loading state', name: 'FoodBloc');
    emit(state.copyWith(isLoading: true, hasError: false, errorMessage: ''));

    final result = await _foodRepository.getAllFoods(page: page, limit: limit);
    developer.log('Repository result received', name: 'FoodBloc');

    await result.fold(
      (failure) async {
        developer.log('Error occurred: ${failure.toString()}',
            name: 'FoodBloc');
        emit(state.copyWith(
            isLoading: false,
            hasError: true,
            errorMessage: NetworkExceptions.getRawErrorMessage(failure)));
      },
      (foodResponse) async {
        developer.log('Success! Foods count: ${foodResponse.foods.length}',
            name: 'FoodBloc');
        if (!emit.isDone) {
          emit(state.copyWith(
            foods: foodResponse.foods,
            isLoading: false,
            hasError: false,
            errorMessage: '',
            currentPage: foodResponse.pagination.page,
            pageSize: limit,
            hasReachedMax: !foodResponse.pagination.hasNext,
            pagination: foodResponse.pagination,
          ));
          developer.log('State updated with ${foodResponse.foods.length} foods',
              name: 'FoodBloc');
        }
      },
    );
  }

  Future<void> _onLoadMoreFood(
    LoadMoreFood event,
    Emitter<FoodState> emit,
  ) async {
    if (state.isLoadingMore || state.hasReachedMax) return;

    final connected = await AppConnectivity.connectivity();

    if (!connected) {
      emit(state.copyWith(
        hasError: true,
        isLoadingMore: false,
        errorMessage: "No internet connection. Please check your network.",
      ));
      return;
    }

    emit(
        state.copyWith(isLoadingMore: true, hasError: false, errorMessage: ''));

    // Calculate next page and read limit
    final nextPage = state.currentPage + 1;
    final limit = state.pageSize;

    try {
      // Choose request based on current filter
      final EitherResult = state.currentQuery != null && state.currentQuery!.isNotEmpty
          ? await _foodRepository.searchFoods(state.currentQuery!, page: nextPage, limit: limit)
          : (state.currentCategory != null && state.currentCategory!.isNotEmpty && state.currentCategory != 'All')
              ? await _foodRepository.getFoodsByCategory(state.currentCategory!, page: nextPage, limit: limit)
              : await _foodRepository.getAllFoods(page: nextPage, limit: limit);

      await EitherResult.fold(
        (failure) async => emit(state.copyWith(
          isLoadingMore: false,
          hasError: true,
          errorMessage: NetworkExceptions.getRawErrorMessage(failure),
        )),
        (foodResponse) async {
          if (!emit.isDone) {
            emit(state.copyWith(
              foods: [...state.foods, ...foodResponse.foods],
              isLoadingMore: false,
              hasError: false,
              errorMessage: '',
              currentPage: nextPage,
              hasReachedMax: !foodResponse.pagination.hasNext,
              pagination: foodResponse.pagination,
            ));
          }
        },
      );
    } catch (e) {
      emit(state.copyWith(
        isLoadingMore: false,
        hasError: true,
        errorMessage: 'Failed to load more items',
      ));
    }
  }

  Future<void> _onRefreshFood(
    RefreshFood event,
    Emitter<FoodState> emit,
  ) async {
    add(FetchFood(page: 1, limit: event.limit ?? state.pageSize));
  }

  Future<void> _onSearchFood(
    SearchFood event,
    Emitter<FoodState> emit,
  ) async {
    final connected = await AppConnectivity.connectivity();

    if (!connected) {
      emit(state.copyWith(
        hasError: true,
        isLoading: false,
        errorMessage: 'No internet connection. Please check your network.',
      ));
      return;
    }

    final page = event.page ?? 1;
    final limit = event.limit ?? state.pageSize;

    emit(state.copyWith(isLoading: true, hasError: false, errorMessage: ''));

    final result = await _foodRepository.searchFoods(event.query, page: page, limit: limit);

    await result.fold(
      (failure) async => emit(state.copyWith(
          isLoading: false,
          hasError: true,
          errorMessage: NetworkExceptions.getRawErrorMessage(failure))),
      (foodResponse) async {
        if (!emit.isDone) {
          emit(state.copyWith(
            foods: foodResponse.foods,
            isLoading: false,
            hasError: false,
            errorMessage: '',
            currentPage: foodResponse.pagination.page,
            pageSize: limit,
            hasReachedMax: !foodResponse.pagination.hasNext,
            pagination: foodResponse.pagination,
            currentQuery: event.query,
            currentCategory: null,
          ));
        }
      },
    );
  }

  Future<void> _onGetFoodByCategory(
    GetFoodByCategory event,
    Emitter<FoodState> emit,
  ) async {
    final connected = await AppConnectivity.connectivity();

    if (!connected) {
      emit(state.copyWith(
        hasError: true,
        isLoading: false,
        errorMessage: 'No internet connection. Please check your network.',
      ));
      return;
    }

    final page = event.page ?? 1;
    final limit = event.limit ?? state.pageSize;

    emit(state.copyWith(isLoading: true, hasError: false, errorMessage: ''));

    final result = await _foodRepository.getFoodsByCategory(event.categoryId, page: page, limit: limit);

    await result.fold(
      (failure) async => emit(state.copyWith(
          isLoading: false,
          hasError: true,
          errorMessage: NetworkExceptions.getRawErrorMessage(failure))),
      (foodResponse) async {
        if (!emit.isDone) {
          emit(state.copyWith(
            foods: foodResponse.foods,
            isLoading: false,
            hasError: false,
            errorMessage: '',
            currentPage: foodResponse.pagination.page,
            pageSize: limit,
            hasReachedMax: !foodResponse.pagination.hasNext,
            pagination: foodResponse.pagination,
            currentCategory: event.categoryId,
            currentQuery: null,
          ));
        }
      },
    );
  }
}
