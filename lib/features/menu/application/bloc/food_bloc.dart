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

    developer.log('Setting loading state', name: 'FoodBloc');
    emit(state.copyWith(isLoading: true, hasError: false, errorMessage: ''));

    final result = await _foodRepository.getAllFoods();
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
      (foods) async {
        developer.log('Success! Foods count: ${foods.length}',
            name: 'FoodBloc');
        if (!emit.isDone) {
          emit(state.copyWith(
            foods: foods,
            isLoading: false,
            hasError: false,
            errorMessage: '',
          ));
          developer.log('State updated with ${foods.length} foods',
              name: 'FoodBloc');
        }
      },
    );
  }

  Future<void> _onLoadMoreFood(
    LoadMoreFood event,
    Emitter<FoodState> emit,
  ) async {
    if (state.isLoadingMore) return;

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

    final result = await _foodRepository.getAllFoods();

    await result.fold(
      (failure) async => emit(state.copyWith(
        isLoadingMore: false,
        hasError: true,
        errorMessage: NetworkExceptions.getRawErrorMessage(failure),
      )),
      (newFoods) async {
        if (!emit.isDone) {
          emit(state.copyWith(
            foods: [...state.foods, ...newFoods],
            isLoadingMore: false,
            hasError: false,
            errorMessage: '',
          ));
        }
      },
    );
  }

  Future<void> _onRefreshFood(
    RefreshFood event,
    Emitter<FoodState> emit,
  ) async {
    add(const FetchFood());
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

    emit(state.copyWith(isLoading: true, hasError: false, errorMessage: ''));

    final result = await _foodRepository.searchFoods(event.query);

    await result.fold(
      (failure) async => emit(state.copyWith(
          isLoading: false,
          hasError: true,
          errorMessage: NetworkExceptions.getRawErrorMessage(failure))),
      (foods) async {
        if (!emit.isDone) {
          emit(state.copyWith(
            foods: foods,
            isLoading: false,
            hasError: false,
            errorMessage: '',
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

    emit(state.copyWith(isLoading: true, hasError: false, errorMessage: ''));

    final result = await _foodRepository.getFoodsByCategory(event.categoryId);

    await result.fold(
      (failure) async => emit(state.copyWith(
          isLoading: false,
          hasError: true,
          errorMessage: NetworkExceptions.getRawErrorMessage(failure))),
      (foods) async {
        if (!emit.isDone) {
          emit(state.copyWith(
            foods: foods,
            isLoading: false,
            hasError: false,
            errorMessage: '',
          ));
        }
      },
    );
  }
}
