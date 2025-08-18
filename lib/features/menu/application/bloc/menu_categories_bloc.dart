import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:kebar_restaurant/core/handlers/app_connectivity.dart';
import 'package:kebar_restaurant/features/menu/domain/entities/menu_category.dart';
import 'package:kebar_restaurant/features/menu/domain/repositories/menu_category_repository.dart';
import 'package:kebar_restaurant/core/handlers/network_exceptions.dart';

part 'menu_categories_event.dart';
part 'menu_categories_state.dart';
part 'menu_categories_bloc.freezed.dart';

@injectable
class MenuCategoriesBloc extends Bloc<MenuCategoriesEvent, MenuCategoriesState> {
  MenuCategoriesBloc(this._menuCategoryRepository) : super(MenuCategoriesState.initial()) {
    on<FetchMenuCategories>(_onFetchMenuCategories);
    on<LoadMoreMenuCategories>(_onLoadMoreMenuCategories);
    on<RefreshMenuCategories>(_onRefreshMenuCategories);
  }

  final MenuCategoryRepository _menuCategoryRepository;

  Future<void> _onFetchMenuCategories(
    FetchMenuCategories event,
    Emitter<MenuCategoriesState> emit,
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

    final result = await _menuCategoryRepository.getMenuCategories();

    await result.fold(
      (failure) async => emit(state.copyWith(
        isLoading: false,
        hasError: true,
        errorMessage: NetworkExceptions.getRawErrorMessage(failure)
      )),
      (categories) async {
        final hasReachedMax = categories.length < state.pageSize;

        if (!emit.isDone) {
          emit(state.copyWith(
            categories: categories,
            isLoading: false,
            hasError: false,
            errorMessage: '',
            currentPage: 1,
            hasReachedMax: hasReachedMax,
          ));
        }
      },
    );
  }

  Future<void> _onLoadMoreMenuCategories(
    LoadMoreMenuCategories event,
    Emitter<MenuCategoriesState> emit,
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

    emit(state.copyWith(isLoadingMore: true, hasError: false, errorMessage: ''));

    // For now, we'll use the same getMenuCategories method
    // In the future, you can implement pagination in the repository
    final result = await _menuCategoryRepository.getMenuCategories();

    await result.fold(
      (failure) async => emit(state.copyWith(
        isLoadingMore: false,
        hasError: true,
        errorMessage: NetworkExceptions.getRawErrorMessage(failure),
      )),
      (newCategories) async {
        final hasReachedMax = newCategories.length < state.pageSize;
        
        if (!emit.isDone) {
          emit(state.copyWith(
            categories: [...state.categories, ...newCategories],
            isLoadingMore: false,
            hasError: false,
            errorMessage: '',
            currentPage: state.currentPage + 1,
            hasReachedMax: hasReachedMax,
          ));
        }
      },
    );
  }

  Future<void> _onRefreshMenuCategories(
    RefreshMenuCategories event,
    Emitter<MenuCategoriesState> emit,
  ) async {
    add(const FetchMenuCategories());
  }
}
