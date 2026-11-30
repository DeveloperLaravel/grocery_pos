
import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/stock_movement.dart';
import '../../domain/usecases/stock_movement_crud_usecases.dart';
import '../../domain/usecases/stock_movement_query_usecases.dart';
import '../../domain/usecases/stock_movement_statistics_usecases.dart';

import 'stock_movements_event.dart';
import 'stock_movements_state.dart';

@injectable
class StockMovementsBloc
    extends Bloc<StockMovementsEvent, StockMovementsState> {
  final StockMovementCrudUseCases _crudUseCases;
  final StockMovementQueryUseCases _queryUseCases;
  final StockMovementStatisticsUseCases _statisticsUseCases;

  StreamSubscription? _watchSubscription;

  StockMovementsBloc(
    this._crudUseCases,
    this._queryUseCases,
    this._statisticsUseCases,
  ) : super(const StockMovementsState()) {
    // =====================================================
    // Queries
    // =====================================================

    on<LoadAllMovementsEvent>(_onLoadAll);
    on<LoadMovementByIdEvent>(_onLoadById);
    on<LoadMovementByNumberEvent>(_onLoadByNumber);
    on<LoadMovementsByProductEvent>(_onLoadByProduct);
    on<LoadMovementsByStoreEvent>(_onLoadByStore);
    on<LoadMovementsByTypeEvent>(_onLoadByType);
    on<LoadMovementsByReferenceEvent>(_onLoadByReference);
    on<LoadMovementsByDateRangeEvent>(_onLoadByDateRange);

    // =====================================================
    // Watch
    // =====================================================

    on<WatchAllMovementsEvent>(_onWatchAll);
    on<WatchMovementsByProductEvent>(_onWatchByProduct);
    on<WatchMovementsByStoreEvent>(_onWatchByStore);
    on<StopWatchingMovementsEvent>(_onStopWatching);

    // =====================================================
    // Operations
    // =====================================================

    on<RecordStockMovementEvent>(_onRecordMovement);
    on<TransferStockEvent>(_onTransferStock);

    // =====================================================
    // Statistics
    // =====================================================

    on<LoadMovementStatisticsEvent>(_onLoadStatistics);
    on<LoadMovementCountByStoreEvent>(_onCountByStore);
    on<LoadMovementCountByProductEvent>(_onCountByProduct);
    on<LoadMovementCountByTypeEvent>(_onCountByType);

    // =====================================================
    // Stock Balance
    // =====================================================

    on<LoadCurrentStockEvent>(_onLoadCurrentStock);
    on<LoadAvailableStockEvent>(_onLoadAvailableStock);
    on<LoadAverageCostEvent>(_onLoadAverageCost);

    // =====================================================
    // UI
    // =====================================================

    on<ClearMovementSelectionEvent>(_onClearSelection);
    on<ClearMovementErrorEvent>(_onClearError);
    on<ResetStockMovementsEvent>(_onReset);
  }

  // =====================================================
  // Helpers
  // =====================================================

  String _errorMessage(Exception error) {
    return error.toString().replaceFirst('Exception: ', '');
  }

  void _handleError(
    Emitter<StockMovementsState> emit,
    Exception error,
  ) {
    emit(state.copyWith(
      isLoading: false,
      errorMessage: _errorMessage(error),
    ));
  }

  List<StockMovement> _sortMovements(
    List<StockMovement> movements,
  ) {
    final result = [...movements];

    result.sort((a, b) {
      final dateComparison =
          b.movementDate.compareTo(a.movementDate);

      return dateComparison != 0
          ? dateComparison
          : b.id.compareTo(a.id);
    });

    return result;
  }

  Future<void> _cancelWatching() async {
    await _watchSubscription?.cancel();
    _watchSubscription = null;
  }

  // =====================================================
  // Load All
  // =====================================================

  Future<void> _onLoadAll(
    LoadAllMovementsEvent event,
    Emitter<StockMovementsState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
    ));

    final result = await _queryUseCases.getAllMovements(
      limit: event.limit,
      offset: event.offset,
    );

    result.fold(
      (error) => _handleError(emit, error),
      (movements) {
        final items = _sortMovements(movements);

        emit(state.copyWith(
          movements: items,
          isLoading: false,
          hasMore: event.limit != null &&
              items.length >= event.limit!,
          currentPage: event.offset == null || event.limit == null
              ? 0
              : (event.offset! ~/ event.limit!),
          selectedStoreId: null,
          selectedProductId: null,
          selectedMovementType: null,
          startDate: null,
          endDate: null,
          errorMessage: null,
        ));
      },
    );
  }

  // =====================================================
  // Load By ID
  // =====================================================

  Future<void> _onLoadById(
    LoadMovementByIdEvent event,
    Emitter<StockMovementsState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
    ));

    final result = await _queryUseCases.getMovementById(event.id);

    result.fold(
      (error) => _handleError(emit, error),
      (movement) {
        emit(state.copyWith(
          selectedMovement: movement,
          isLoading: false,
          errorMessage: null,
        ));
      },
    );
  }

  // =====================================================
  // Load By Number
  // =====================================================

  Future<void> _onLoadByNumber(
    LoadMovementByNumberEvent event,
    Emitter<StockMovementsState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
    ));

    final result = await _queryUseCases.getMovementByNumber(
      event.number,
    );

    result.fold(
      (error) => _handleError(emit, error),
      (movement) {
        emit(state.copyWith(
          selectedMovement: movement,
          isLoading: false,
          errorMessage: null,
        ));
      },
    );
  }

  // =====================================================
  // Load By Product
  // =====================================================

  Future<void> _onLoadByProduct(
    LoadMovementsByProductEvent event,
    Emitter<StockMovementsState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
    ));

    final result = await _queryUseCases.getMovementsByProduct(
      event.productId,
      limit: event.limit,
      offset: event.offset,
    );

    result.fold(
      (error) => _handleError(emit, error),
      (movements) {
        emit(state.copyWith(
          movements: _sortMovements(movements),
          selectedProductId: event.productId,
          selectedStoreId: null,
          selectedMovementType: null,
          startDate: null,
          endDate: null,
          isLoading: false,
          errorMessage: null,
        ));
      },
    );
  }

  // =====================================================
  // Load By Store
  // =====================================================

  Future<void> _onLoadByStore(
    LoadMovementsByStoreEvent event,
    Emitter<StockMovementsState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
    ));

    final result = await _queryUseCases.getMovementsByStore(
      event.storeId,
      limit: event.limit,
      offset: event.offset,
    );

    result.fold(
      (error) => _handleError(emit, error),
      (movements) {
        emit(state.copyWith(
          movements: _sortMovements(movements),
          selectedStoreId: event.storeId,
          selectedProductId: null,
          selectedMovementType: null,
          startDate: null,
          endDate: null,
          isLoading: false,
          errorMessage: null,
        ));
      },
    );
  }

  // =====================================================
  // Load By Type
  // =====================================================

  Future<void> _onLoadByType(
    LoadMovementsByTypeEvent event,
    Emitter<StockMovementsState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
    ));

    final result = await _queryUseCases.getMovementsByType(
      event.type,
    );

    result.fold(
      (error) => _handleError(emit, error),
      (movements) {
        emit(state.copyWith(
          movements: _sortMovements(movements),
          selectedMovementType: event.type,
          selectedStoreId: null,
          selectedProductId: null,
          startDate: null,
          endDate: null,
          isLoading: false,
          errorMessage: null,
        ));
      },
    );
  }

  // =====================================================
  // Load By Reference
  // =====================================================

  Future<void> _onLoadByReference(
    LoadMovementsByReferenceEvent event,
    Emitter<StockMovementsState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
    ));

    final result = await _queryUseCases.getMovementsByReference(
      referenceType: event.referenceType,
      referenceId: event.referenceId,
    );

    result.fold(
      (error) => _handleError(emit, error),
      (movements) {
        emit(state.copyWith(
          movements: _sortMovements(movements),
          isLoading: false,
          errorMessage: null,
        ));
      },
    );
  }

  // =====================================================
  // Load By Date Range
  // =====================================================

  Future<void> _onLoadByDateRange(
    LoadMovementsByDateRangeEvent event,
    Emitter<StockMovementsState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
    ));

    final result = await _queryUseCases.getMovementsByDateRange(
      startDate: event.startDate,
      endDate: event.endDate,
      storeId: event.storeId,
      productId: event.productId,
    );

    result.fold(
      (error) => _handleError(emit, error),
      (movements) {
        emit(state.copyWith(
          movements: _sortMovements(movements),
          selectedStoreId: event.storeId,
          selectedProductId: event.productId,
          selectedMovementType: null,
          startDate: event.startDate,
          endDate: event.endDate,
          isLoading: false,
          errorMessage: null,
        ));
      },
    );
  }

  // =====================================================
  // Watch All
  // =====================================================

  Future<void> _onWatchAll(
    WatchAllMovementsEvent event,
    Emitter<StockMovementsState> emit,
  ) async {
    await _cancelWatching();

    emit(state.copyWith(
      isWatching: true,
      activeWatch: StockMovementsWatchList.all,
      errorMessage: null,
    ));

    _watchSubscription = _queryUseCases.watchAllMovements().listen(
      (result) {
        if (isClosed) return;

        result.fold(
          (error) {
            add(StockMovementsEvent.clearError());
          },
          (movements) {
            add(StockMovementsEvent.loadAll());
          },
        );
      },
      onError: (Object error) {
        if (!isClosed) {
          add(StockMovementsEvent.clearError());
        }
      },
    );
  }

  // =====================================================
  // Watch By Product
  // =====================================================

  Future<void> _onWatchByProduct(
    WatchMovementsByProductEvent event,
    Emitter<StockMovementsState> emit,
  ) async {
    await _cancelWatching();

    emit(state.copyWith(
      isWatching: true,
      activeWatch: StockMovementsWatchList.byProduct,
      selectedProductId: event.productId,
      errorMessage: null,
    ));

    _watchSubscription = _queryUseCases
        .watchMovementsByProduct(event.productId)
        .listen(
      (result) {
        if (isClosed) return;

        result.fold(
          (error) {
            add(StockMovementsEvent.clearError());
          },
          (movements) {
            add(StockMovementsEvent.loadByProduct(
              productId: event.productId,
            ));
          },
        );
      },
      onError: (Object error) {
        if (!isClosed) {
          add(StockMovementsEvent.clearError());
        }
      },
    );
  }

  // =====================================================
  // Watch By Store
  // =====================================================

  Future<void> _onWatchByStore(
    WatchMovementsByStoreEvent event,
    Emitter<StockMovementsState> emit,
  ) async {
    await _cancelWatching();

    emit(state.copyWith(
      isWatching: true,
      activeWatch: StockMovementsWatchList.byStore,
      selectedStoreId: event.storeId,
      errorMessage: null,
    ));

    _watchSubscription = _queryUseCases
        .watchMovementsByStore(event.storeId)
        .listen(
      (result) {
        if (isClosed) return;

        result.fold(
          (error) {
            add(StockMovementsEvent.clearError());
          },
          (movements) {
            add(StockMovementsEvent.loadByStore(
              storeId: event.storeId,
            ));
          },
        );
      },
      onError: (Object error) {
        if (!isClosed) {
          add(StockMovementsEvent.clearError());
        }
      },
    );
  }

  // =====================================================
  // Stop Watching
  // =====================================================

  Future<void> _onStopWatching(
    StopWatchingMovementsEvent event,
    Emitter<StockMovementsState> emit,
  ) async {
    await _cancelWatching();

    emit(state.copyWith(
      isWatching: false,
      activeWatch: null,
    ));
  }

  // =====================================================
  // Record Movement
  // =====================================================

  Future<void> _onRecordMovement(
    RecordStockMovementEvent event,
    Emitter<StockMovementsState> emit,
  ) async {
    emit(state.copyWith(
      isRecording: true,
      recordError: null,
      operationSuccess: false,
      successMessage: null,
    ));

    final result = await _crudUseCases.recordMovement(
      storeId: event.storeId,
      productId: event.productId,
      productUnitId: event.productUnitId,
      movementNumber: event.movementNumber,
      movementType: event.movementType,
      referenceType: event.referenceType,
      referenceId: event.referenceId,
      enteredQuantity: event.enteredQuantity,
      conversionFactor: event.conversionFactor,
      unitName: event.unitName,
      unitCost: event.unitCost,
      note: event.note,
      createdBy: event.createdBy,
      movementDate: event.movementDate,
      adjustmentIsIncoming: event.adjustmentIsIncoming,
    );

    result.fold(
      (error) {
        emit(state.copyWith(
          isRecording: false,
          recordError: _errorMessage(error),
          operationSuccess: false,
        ));
      },
      (id) {
        emit(state.copyWith(
          isRecording: false,
          lastCreatedMovementId: id,
          operationSuccess: true,
          successMessage: 'تم تسجيل حركة المخزون بنجاح.',
          recordError: null,
        ));

        add(const StockMovementsEvent.loadStatistics());

        if (!state.isWatching) {
          add(const StockMovementsEvent.loadAll());
        }
      },
    );
  }

  // =====================================================
  // Transfer Stock
  // =====================================================

  Future<void> _onTransferStock(
    TransferStockEvent event,
    Emitter<StockMovementsState> emit,
  ) async {
    emit(state.copyWith(
      isTransferring: true,
      transferError: null,
      operationSuccess: false,
      successMessage: null,
    ));

    final result = await _crudUseCases.transferStock(
      fromStoreId: event.fromStoreId,
      toStoreId: event.toStoreId,
      productId: event.productId,
      productUnitId: event.productUnitId,
      enteredQuantity: event.enteredQuantity,
      conversionFactor: event.conversionFactor,
      unitName: event.unitName,
      movementNumber: event.movementNumber,
      unitCost: event.unitCost,
      createdBy: event.createdBy,
      note: event.note,
      movementDate: event.movementDate,
    );

    result.fold(
      (error) {
        emit(state.copyWith(
          isTransferring: false,
          transferError: _errorMessage(error),
          operationSuccess: false,
        ));
      },
      (_) {
        emit(state.copyWith(
          isTransferring: false,
          operationSuccess: true,
          successMessage: 'تم تحويل المخزون بنجاح.',
          transferError: null,
        ));

        add(const StockMovementsEvent.loadStatistics());

        if (!state.isWatching) {
          add(const StockMovementsEvent.loadAll());
        }
      },
    );
  }

  // =====================================================
  // Statistics
  // =====================================================

  Future<void> _onLoadStatistics(
    LoadMovementStatisticsEvent event,
    Emitter<StockMovementsState> emit,
  ) async {
    emit(state.copyWith(
      isLoadingStatistics: true,
      statisticsError: null,
    ));

    final results = await Future.wait([
      _statisticsUseCases.countMovements(),
      _statisticsUseCases.countMovementsByType('in'),
      _statisticsUseCases.countMovementsByType('out'),
      _statisticsUseCases.countMovementsByType('adjustment'),
      _statisticsUseCases.countMovementsByType('transfer_in'),
      _statisticsUseCases.countMovementsByType('transfer_out'),
    ]);

    final errors = results.where((result) => result.isLeft());

    if (errors.isNotEmpty) {
      final error = results
          .firstWhere((result) => result.isLeft())
          .fold((error) => error, (_) => Exception('خطأ غير معروف'));

      emit(state.copyWith(
        isLoadingStatistics: false,
        statisticsError: _errorMessage(error),
      ));

      return;
    }

    final total = results[0].getRight().toNullable() ?? 0;
    final incoming = results[1].getRight().toNullable() ?? 0;
    final outgoing = results[2].getRight().toNullable() ?? 0;
    final adjustment = results[3].getRight().toNullable() ?? 0;
    final transferIn = results[4].getRight().toNullable() ?? 0;
    final transferOut = results[5].getRight().toNullable() ?? 0;

    emit(state.copyWith(
      isLoadingStatistics: false,
      totalMovements: total,
      incomingCount: incoming,
      outgoingCount: outgoing,
      adjustmentCount: adjustment,
      transferCount: transferIn + transferOut,
      statisticsError: null,
    ));
  }

  // =====================================================
  // Count By Store
  // =====================================================

  Future<void> _onCountByStore(
    LoadMovementCountByStoreEvent event,
    Emitter<StockMovementsState> emit,
  ) async {
    final result = await _statisticsUseCases.countMovementsByStore(
      event.storeId,
    );

    result.fold(
      (error) => emit(state.copyWith(
        statisticsError: _errorMessage(error),
      )),
      (count) => emit(state.copyWith(
        storeMovementCount: count,
        statisticsError: null,
      )),
    );
  }

  // =====================================================
  // Count By Product
  // =====================================================

  Future<void> _onCountByProduct(
    LoadMovementCountByProductEvent event,
    Emitter<StockMovementsState> emit,
  ) async {
    final result = await _statisticsUseCases.countMovementsByProduct(
      event.productId,
    );

    result.fold(
      (error) => emit(state.copyWith(
        statisticsError: _errorMessage(error),
      )),
      (count) => emit(state.copyWith(
        productMovementCount: count,
        statisticsError: null,
      )),
    );
  }

  // =====================================================
  // Count By Type
  // =====================================================

  Future<void> _onCountByType(
    LoadMovementCountByTypeEvent event,
    Emitter<StockMovementsState> emit,
  ) async {
    final result = await _statisticsUseCases.countMovementsByType(
      event.type,
    );

    result.fold(
      (error) => emit(state.copyWith(
        statisticsError: _errorMessage(error),
      )),
      (count) => emit(state.copyWith(
        typeMovementCount: count,
        statisticsError: null,
      )),
    );
  }

  // =====================================================
  // Current Stock
  // =====================================================

  Future<void> _onLoadCurrentStock(
    LoadCurrentStockEvent event,
    Emitter<StockMovementsState> emit,
  ) async {
    emit(state.copyWith(
      isLoadingBalance: true,
      balanceError: null,
    ));

    final result = await _statisticsUseCases.getCurrentStock(
      storeId: event.storeId,
      productId: event.productId,
    );

    result.fold(
      (error) => emit(state.copyWith(
        isLoadingBalance: false,
        balanceError: _errorMessage(error),
      )),
      (quantity) => emit(state.copyWith(
        currentStock: quantity,
        isLoadingBalance: false,
        balanceError: null,
      )),
    );
  }

  // =====================================================
  // Available Stock
  // =====================================================

  Future<void> _onLoadAvailableStock(
    LoadAvailableStockEvent event,
    Emitter<StockMovementsState> emit,
  ) async {
    emit(state.copyWith(
      isLoadingBalance: true,
      balanceError: null,
    ));

    final result = await _statisticsUseCases.getAvailableStock(
      storeId: event.storeId,
      productId: event.productId,
    );

    result.fold(
      (error) => emit(state.copyWith(
        isLoadingBalance: false,
        balanceError: _errorMessage(error),
      )),
      (quantity) => emit(state.copyWith(
        availableStock: quantity,
        isLoadingBalance: false,
        balanceError: null,
      )),
    );
  }

  // =====================================================
  // Average Cost
  // =====================================================

  Future<void> _onLoadAverageCost(
    LoadAverageCostEvent event,
    Emitter<StockMovementsState> emit,
  ) async {
    emit(state.copyWith(
      isLoadingBalance: true,
      balanceError: null,
    ));

    final result = await _statisticsUseCases.getAverageCost(
      storeId: event.storeId,
      productId: event.productId,
    );

    result.fold(
      (error) => emit(state.copyWith(
        isLoadingBalance: false,
        balanceError: _errorMessage(error),
      )),
      (cost) => emit(state.copyWith(
        averageCost: cost,
        isLoadingBalance: false,
        balanceError: null,
      )),
    );
  }

  // =====================================================
  // Clear Selection
  // =====================================================

  void _onClearSelection(
    ClearMovementSelectionEvent event,
    Emitter<StockMovementsState> emit,
  ) {
    emit(state.copyWith(
      selectedMovement: null,
    ));
  }

  // =====================================================
  // Clear Error
  // =====================================================

  void _onClearError(
    ClearMovementErrorEvent event,
    Emitter<StockMovementsState> emit,
  ) {
    emit(state.copyWith(
      errorMessage: null,
      recordError: null,
      transferError: null,
      statisticsError: null,
      balanceError: null,
    ));
  }

  // =====================================================
  // Reset
  // =====================================================

  Future<void> _onReset(
    ResetStockMovementsEvent event,
    Emitter<StockMovementsState> emit,
  ) async {
    await _cancelWatching();

    emit(const StockMovementsState());
  }

  @override
  Future<void> close() async {
    await _cancelWatching();
    return super.close();
  }
}
