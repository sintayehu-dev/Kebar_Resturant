import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:kebar_restaurant/core/handlers/app_connectivity.dart';
import 'package:kebar_restaurant/core/handlers/network_exceptions.dart';
import 'package:kebar_restaurant/features/table_reservation/domain/entities/tables/table_api_models.dart';
import 'package:kebar_restaurant/features/table_reservation/domain/repositories/table_repository.dart';
import 'dart:developer' as developer;

part 'table_event.dart';
part 'table_state.dart';
part 'table_bloc.freezed.dart';

@injectable
class TableBloc extends Bloc<TableEvent, TableState> {
  TableBloc(this._tableRepository) : super(TableState.initial()) {
    on<FetchTables>(_onFetchTables);
    on<LoadMoreTables>(_onLoadMoreTables);
    on<RefreshTables>(_onRefreshTables);
    on<FetchAvailableTables>(_onFetchAvailableTables);
    on<GetTableById>(_onGetTableById);
  }

  final TableRepository _tableRepository;

  Future<void> _onFetchTables(
    FetchTables event,
    Emitter<TableState> emit,
  ) async {
    developer.log('Event: FetchTables(page: ${event.page}, limit: ${event.limit})', name: 'TableBloc');
    if (state.isLoading && state.tables.isNotEmpty) {
      developer.log('Fetch skipped (already loading and tables not empty)', name: 'TableBloc');
      return;
    }
    developer.log('Starting fetch tables', name: 'TableBloc');
    final connected = await AppConnectivity.connectivity();
    if (!connected) {
      developer.log('No internet connection', name: 'TableBloc');
      emit(state.copyWith(
        hasError: true,
        isLoading: false,
        errorMessage: 'No internet connection. Please check your network.',
      ));
      return;
    }

    final int page = event.page ?? state.currentPage;
    final int limit = event.limit ?? state.pageSize;
    developer.log('Requesting tables page=$page limit=$limit', name: 'TableBloc');

    emit(state.copyWith(isLoading: true, hasError: false, errorMessage: ''));

    final result = await _tableRepository.getAllTables(page: page, limit: limit);

    await result.fold(
      (failure) async {
        developer.log('Fetch failed: ${NetworkExceptions.getRawErrorMessage(failure)}', name: 'TableBloc');
        emit(state.copyWith(
        isLoading: false,
        hasError: true,
        errorMessage: NetworkExceptions.getRawErrorMessage(failure),
      ));
      },
      (tablesResponse) async {
        developer.log('Fetch success: ${tablesResponse.tables.length} tables, page=${tablesResponse.pagination.page}', name: 'TableBloc');
        if (!emit.isDone) {
          emit(state.copyWith(
            tables: tablesResponse.tables,
            isLoading: false,
            hasError: false,
            errorMessage: '',
            currentPage: tablesResponse.pagination.page,
            pageSize: limit,
            hasReachedMax: !tablesResponse.pagination.hasNext,
            pagination: tablesResponse.pagination,
            availableOnly: false,
          ));
        }
      },
    );
  }

  Future<void> _onLoadMoreTables(
    LoadMoreTables event,
    Emitter<TableState> emit,
  ) async {
    if (state.isLoadingMore || state.hasReachedMax) return;

    final connected = await AppConnectivity.connectivity();
    if (!connected) {
      emit(state.copyWith(
        hasError: true,
        isLoadingMore: false,
        errorMessage: 'No internet connection. Please check your network.',
      ));
      return;
    }

    emit(state.copyWith(isLoadingMore: true, hasError: false, errorMessage: ''));

    final nextPage = state.currentPage + 1;
    final limit = state.pageSize;

    // If currently viewing available-only, we do not have paginated API in repo.
    if (state.availableOnly) {
      // For now, treat as no pagination available.
      emit(state.copyWith(isLoadingMore: false, hasReachedMax: true));
      return;
    }

    final result = await _tableRepository.getAllTables(page: nextPage, limit: limit);
    await result.fold(
      (failure) async => emit(state.copyWith(
        isLoadingMore: false,
        hasError: true,
        errorMessage: NetworkExceptions.getRawErrorMessage(failure),
      )),
      (tablesResponse) async {
        if (!emit.isDone) {
          emit(state.copyWith(
            tables: [...state.tables, ...tablesResponse.tables],
            isLoadingMore: false,
            hasError: false,
            errorMessage: '',
            currentPage: nextPage,
            hasReachedMax: !tablesResponse.pagination.hasNext,
            pagination: tablesResponse.pagination,
          ));
        }
      },
    );
  }

  Future<void> _onRefreshTables(
    RefreshTables event,
    Emitter<TableState> emit,
  ) async {
    if (state.availableOnly) {
      add(FetchAvailableTables(page: 1, limit: event.limit ?? state.pageSize));
    } else {
      add(FetchTables(page: 1, limit: event.limit ?? state.pageSize));
    }
  }

  Future<void> _onFetchAvailableTables(
    FetchAvailableTables event,
    Emitter<TableState> emit,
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

    final result = await _tableRepository.getAvailableTables(page: page, limit: limit);
    await result.fold(
      (failure) async => emit(state.copyWith(
        isLoading: false,
        hasError: true,
        errorMessage: NetworkExceptions.getRawErrorMessage(failure),
      )),
      (tables) async {
        if (!emit.isDone) {
          // Available list returns List<TableEntity> without pagination info.
          emit(state.copyWith(
            tables: tables,
            isLoading: false,
            hasError: false,
            errorMessage: '',
            currentPage: 1,
            pageSize: limit,
            hasReachedMax: true,
            pagination: null,
            availableOnly: true,
          ));
        }
      },
    );
  }

  Future<void> _onGetTableById(
    GetTableById event,
    Emitter<TableState> emit,
  ) async {
    final connected = await AppConnectivity.connectivity();
    if (!connected) {
      emit(state.copyWith(
        hasError: true,
        errorMessage: 'No internet connection. Please check your network.',
      ));
      return;
    }

    final result = await _tableRepository.getTableByTableId(event.tableId);
    await result.fold(
      (failure) async => emit(state.copyWith(
        hasError: true,
        errorMessage: NetworkExceptions.getRawErrorMessage(failure),
      )),
      (table) async => emit(state.copyWith(selectedTable: table)),
    );
  }
}


