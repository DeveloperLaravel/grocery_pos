import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/product_stock.dart';
import '../../domain/usecases/product_stock_crud_usecases.dart';
import '../../domain/usecases/product_stock_query_usecases.dart';
import '../../domain/usecases/product_stock_statistics_usecases.dart';

import 'product_stocks_event.dart';
import 'product_stocks_state.dart';

@injectable
class ProductStocksBloc extends Bloc<ProductStocksEvent, ProductStocksState> {
  final ProductStockCrudUseCases _crudUseCases;
  final ProductStockQueryUseCases _queryUseCases;
  final ProductStockStatisticsUseCases _statisticsUseCases;

  StreamSubscription<Either<Exception, List<ProductStock>>>? _subscription;

  StreamSubscription<Either<Exception, ProductStock?>>? _productSubscription;
  int _watchGeneration = 0;

  ProductStocksBloc(
    this._crudUseCases,
    this._queryUseCases,
    this._statisticsUseCases,
  ) : super(ProductStocksState.initial()) {
    on<ProductStocksEvent>(
      _onEvent,
      transformer: (events, mapper) => events.asyncExpand(mapper),
    );
  }

  // =====================================================
  // Event Dispatcher
  // =====================================================

  Future<void> _onEvent(
    ProductStocksEvent event,
    Emitter<ProductStocksState> emit,
  ) async {
    await event.map<Future<void>>(
      // Queries
      loadAll: (_) => _loadAll(emit),
      loadActive: (_) => _loadActive(emit),
      getById: (e) => _getById(e.id, emit),
      getProductStock: (e) => _getProductStock(
        e.storeId,
        e.productId,
        emit,
      ),
      loadByStore: (e) => _loadByStore(
        e.storeId,
        e.activeOnly,
        emit,
      ),
      loadByProduct: (e) => _loadByProduct(
        e.productId,
        e.activeOnly,
        emit,
      ),
      loadLowStocks: (e) => _loadLowStocks(e.storeId, emit),
      loadOutOfStock: (e) => _loadOutOfStock(e.storeId, emit),

      // CRUD
      insert: (e) => _insert(e.stock, emit),
      update: (e) => _update(e.stock, emit),
      activate: (e) => _activate(e.id, emit),
      deactivate: (e) => _deactivate(e.id, emit),

      // Watch
      watchAll: (_) => _watchAll(emit),
      watchActive: (_) => _watchActive(emit),
      watchByStore: (e) => _watchByStore(e.storeId, emit),
      watchProductStock: (e) => _watchProductStock(
        e.storeId,
        e.productId,
        emit,
      ),
      watchLowStocks: (e) => _watchLowStocks(e.storeId, emit),
      watchOutOfStock: (e) => _watchOutOfStock(e.storeId, emit),
      stopWatching: (_) => _stopWatching(emit),
      watchListUpdated: (e) => _watchListUpdated(e, emit),
      watchProductUpdated: (e) => _watchProductUpdated(e, emit),
      watchFailed: (e) => _watchFailed(e, emit),
      watchDone: (e) => _watchDone(e, emit),

      // Statistics
      loadStatistics: (e) => _loadStatistics(e.storeId, emit),

      // Refresh
      refresh: (_) => _refresh(emit),

      // Selection
      selectStock: (e) => _selectStock(e.stock, emit),
      clearSelection: (_) => _clearSelection(emit),

      // Errors
      clearError: (_) => _clearError(emit),
    );
  }

  // =====================================================
  // Error Handling
  // =====================================================

  void _emitError(
    Emitter<ProductStocksState> emit,
    Exception error,
  ) {
    emit(
      state.copyWith(
        isLoading: false,
        isSaving: false,
        isLoadingStatistics: false,
        errorMessage: error.toString(),
        isSuccess: false,
        successMessage: null,
      ),
    );
  }

  void _emitSuccess(
    Emitter<ProductStocksState> emit,
    String message,
  ) {
    emit(
      state.copyWith(
        isSaving: false,
        isSuccess: true,
        successMessage: message,
        errorMessage: null,
      ),
    );
  }

  // =====================================================
  // Queries
  // =====================================================

  Future<void> _loadAll(
    Emitter<ProductStocksState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
    ));

    final result = await _queryUseCases.getAllStocks();

    result.fold(
      (error) => _emitError(emit, error),
      (stocks) {
        emit(state.copyWith(
          stocks: stocks,
          isLoading: false,
          errorMessage: null,
        ));
      },
    );
  }

  Future<void> _loadActive(
    Emitter<ProductStocksState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
    ));

    final result = await _queryUseCases.getActiveStocks();

    result.fold(
      (error) => _emitError(emit, error),
      (stocks) {
        emit(state.copyWith(
          stocks: stocks,
          isLoading: false,
          activeOnly: true,
          errorMessage: null,
        ));
      },
    );
  }

  Future<void> _getById(
    int id,
    Emitter<ProductStocksState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
    ));

    final result = await _queryUseCases.getStockById(id);

    result.fold(
      (error) => _emitError(emit, error),
      (stock) {
        emit(state.copyWith(
          selectedStock: stock,
          isLoading: false,
        ));
      },
    );
  }

  Future<void> _getProductStock(
    int storeId,
    int productId,
    Emitter<ProductStocksState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
    ));

    final result = await _queryUseCases.getProductStock(
      storeId: storeId,
      productId: productId,
    );

    result.fold(
      (error) => _emitError(emit, error),
      (stock) {
        emit(state.copyWith(
          productStock: stock,
          currentStoreId: storeId,
          currentProductId: productId,
          isLoading: false,
        ));
      },
    );
  }

  Future<void> _loadByStore(
    int storeId,
    bool activeOnly,
    Emitter<ProductStocksState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      currentStoreId: storeId,
      activeOnly: activeOnly,
      errorMessage: null,
    ));

    final result = await _queryUseCases.getStocksByStore(
      storeId,
      activeOnly: activeOnly,
    );

    result.fold(
      (error) => _emitError(emit, error),
      (stocks) {
        emit(state.copyWith(
          stocks: stocks,
          isLoading: false,
        ));
      },
    );
  }

  Future<void> _loadByProduct(
    int productId,
    bool activeOnly,
    Emitter<ProductStocksState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      currentProductId: productId,
      activeOnly: activeOnly,
      errorMessage: null,
    ));

    final result = await _queryUseCases.getStocksByProduct(
      productId,
      activeOnly: activeOnly,
    );

    result.fold(
      (error) => _emitError(emit, error),
      (stocks) {
        emit(state.copyWith(
          stocks: stocks,
          isLoading: false,
        ));
      },
    );
  }

  Future<void> _loadLowStocks(
    int? storeId,
    Emitter<ProductStocksState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
    ));

    final result = await _queryUseCases.getLowStocks(
      storeId: storeId,
    );

    result.fold(
      (error) => _emitError(emit, error),
      (stocks) {
        emit(state.copyWith(
          lowStocks: stocks,
          isLoading: false,
          currentStoreId: storeId,
        ));
      },
    );
  }

  Future<void> _loadOutOfStock(
    int? storeId,
    Emitter<ProductStocksState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
    ));

    final result = await _queryUseCases.getOutOfStock(
      storeId: storeId,
    );

    result.fold(
      (error) => _emitError(emit, error),
      (stocks) {
        emit(state.copyWith(
          outOfStock: stocks,
          isLoading: false,
          currentStoreId: storeId,
        ));
      },
    );
  }

  // =====================================================
  // CRUD
  // =====================================================

  Future<void> _insert(
    ProductStock stock,
    Emitter<ProductStocksState> emit,
  ) async {
    emit(state.copyWith(
      isSaving: true,
      isSuccess: false,
      errorMessage: null,
    ));

    final result = await _crudUseCases.insertStock(stock);

    await result.fold(
      (error) async => _emitError(emit, error),
      (id) async {
        _emitSuccess(emit, 'تمت إضافة المخزون بنجاح');

        if (!state.isWatching) {
          await _refresh(emit);
        }
      },
    );
  }

  Future<void> _update(
    ProductStock stock,
    Emitter<ProductStocksState> emit,
  ) async {
    emit(state.copyWith(
      isSaving: true,
      isSuccess: false,
      errorMessage: null,
    ));

    final result = await _crudUseCases.updateStock(stock);

    await result.fold(
      (error) async => _emitError(emit, error),
      (updated) async {
        if (!updated) {
          emit(state.copyWith(
            isSaving: false,
            errorMessage: 'لم يتم العثور على سجل المخزون للتعديل',
          ));
          return;
        }

        _emitSuccess(emit, 'تم تعديل المخزون بنجاح');

        if (!state.isWatching) {
          await _refresh(emit);
        }
      },
    );
  }

  Future<void> _activate(
    int id,
    Emitter<ProductStocksState> emit,
  ) async {
    emit(state.copyWith(
      isSaving: true,
      errorMessage: null,
    ));

    final result = await _crudUseCases.activateStock(id);

    await result.fold(
      (error) async => _emitError(emit, error),
      (count) async {
        if (count == 0) {
          emit(state.copyWith(
            isSaving: false,
            errorMessage: 'لم يتم العثور على سجل المخزون',
          ));
          return;
        }

        _emitSuccess(emit, 'تم تفعيل المخزون بنجاح');

        if (!state.isWatching) {
          await _refresh(emit);
        }
      },
    );
  }

  Future<void> _deactivate(
    int id,
    Emitter<ProductStocksState> emit,
  ) async {
    emit(state.copyWith(
      isSaving: true,
      errorMessage: null,
    ));

    final result = await _crudUseCases.deactivateStock(id);

    await result.fold(
      (error) async => _emitError(emit, error),
      (count) async {
        if (count == 0) {
          emit(state.copyWith(
            isSaving: false,
            errorMessage: 'لم يتم العثور على سجل المخزون',
          ));
          return;
        }

        _emitSuccess(emit, 'تم تعطيل المخزون بنجاح');

        if (!state.isWatching) {
          await _refresh(emit);
        }
      },
    );
  }

  // =====================================================
  // Stream Management
  // =====================================================

  Future<void> _cancelSubscriptions() async {
    final subscriptions = [
      if (_subscription != null) _subscription!.cancel(),
      if (_productSubscription != null) _productSubscription!.cancel(),
    ];
    _subscription = null;
    _productSubscription = null;
    await Future.wait(subscriptions);
  }

  Future<void> _watchList(
    Stream<Either<Exception, List<ProductStock>>> stream,
    Emitter<ProductStocksState> emit, {
    required ProductStocksWatchList target,
    required int? storeId,
    bool activeOnly = false,
  }) async {
    final subscriptionId = ++_watchGeneration;

    try {
      await _cancelSubscriptions();
    } on Exception catch (error) {
      _emitWatchFailure(emit, error.toString());
      return;
    }

    emit(state.copyWith(
      isWatching: true,
      isLoading: true,
      currentStoreId: storeId,
      activeOnly: activeOnly,
      errorMessage: null,
    ));

    try {
      _subscription = stream.listen(
        (result) {
          if (isClosed) return;

          result.fold(
            (error) => add(
              ProductStocksEvent.watchFailed(
                subscriptionId: subscriptionId,
                message: error.toString(),
              ),
            ),
            (stocks) => add(
              ProductStocksEvent.watchListUpdated(
                subscriptionId: subscriptionId,
                target: target,
                stocks: stocks,
              ),
            ),
          );
        },
        onError: (Object error) {
          if (!isClosed) {
            add(
              ProductStocksEvent.watchFailed(
                subscriptionId: subscriptionId,
                message: error.toString(),
              ),
            );
          }
        },
        onDone: () {
          if (!isClosed) {
            add(ProductStocksEvent.watchDone(
              subscriptionId: subscriptionId,
            ));
          }
        },
      );
    } on Exception catch (error) {
      await _watchFailed(
        WatchFailedEvent(
          subscriptionId: subscriptionId,
          message: error.toString(),
        ),
        emit,
      );
    }
  }

  Future<void> _watchAll(
    Emitter<ProductStocksState> emit,
  ) async {
    await _watchList(
      _queryUseCases.watchAllStocks(),
      emit,
      target: ProductStocksWatchList.stocks,
      storeId: null,
    );
  }

  Future<void> _watchActive(
    Emitter<ProductStocksState> emit,
  ) async {
    await _watchList(
      _queryUseCases.watchActiveStocks(),
      emit,
      target: ProductStocksWatchList.stocks,
      storeId: null,
      activeOnly: true,
    );
  }

  Future<void> _watchByStore(
    int storeId,
    Emitter<ProductStocksState> emit,
  ) async {
    await _watchList(
      _queryUseCases.watchStocksByStore(storeId),
      emit,
      target: ProductStocksWatchList.stocks,
      storeId: storeId,
    );
  }

  Future<void> _watchLowStocks(
    int? storeId,
    Emitter<ProductStocksState> emit,
  ) async {
    await _watchList(
      _queryUseCases.watchLowStocks(storeId: storeId),
      emit,
      target: ProductStocksWatchList.lowStocks,
      storeId: storeId,
    );
  }

  Future<void> _watchOutOfStock(
    int? storeId,
    Emitter<ProductStocksState> emit,
  ) async {
    await _watchList(
      _queryUseCases.watchOutOfStock(storeId: storeId),
      emit,
      target: ProductStocksWatchList.outOfStock,
      storeId: storeId,
    );
  }

  Future<void> _watchProductStock(
    int storeId,
    int productId,
    Emitter<ProductStocksState> emit,
  ) async {
    final subscriptionId = ++_watchGeneration;

    try {
      await _cancelSubscriptions();
    } on Exception catch (error) {
      _emitWatchFailure(emit, error.toString());
      return;
    }

    emit(state.copyWith(
      isWatching: true,
      isLoading: true,
      currentStoreId: storeId,
      currentProductId: productId,
      errorMessage: null,
    ));

    try {
      _productSubscription = _queryUseCases
          .watchProductStock(
        storeId: storeId,
        productId: productId,
      )
          .listen(
        (result) {
          if (isClosed) return;

          result.fold(
            (error) => add(
              ProductStocksEvent.watchFailed(
                subscriptionId: subscriptionId,
                message: error.toString(),
              ),
            ),
            (stock) => add(
              ProductStocksEvent.watchProductUpdated(
                subscriptionId: subscriptionId,
                stock: stock,
              ),
            ),
          );
        },
        onError: (Object error) {
          if (!isClosed) {
            add(
              ProductStocksEvent.watchFailed(
                subscriptionId: subscriptionId,
                message: error.toString(),
              ),
            );
          }
        },
        onDone: () {
          if (!isClosed) {
            add(ProductStocksEvent.watchDone(
              subscriptionId: subscriptionId,
            ));
          }
        },
      );
    } on Exception catch (error) {
      await _watchFailed(
        WatchFailedEvent(
          subscriptionId: subscriptionId,
          message: error.toString(),
        ),
        emit,
      );
    }
  }

  Future<void> _watchListUpdated(
    WatchListUpdatedEvent event,
    Emitter<ProductStocksState> emit,
  ) async {
    if (event.subscriptionId != _watchGeneration) return;

    switch (event.target) {
      case ProductStocksWatchList.stocks:
        emit(state.copyWith(
          stocks: event.stocks,
          isLoading: false,
          isWatching: true,
          errorMessage: null,
        ));
        break;
      case ProductStocksWatchList.lowStocks:
        emit(state.copyWith(
          lowStocks: event.stocks,
          isLoading: false,
          isWatching: true,
          errorMessage: null,
        ));
        break;
      case ProductStocksWatchList.outOfStock:
        emit(state.copyWith(
          outOfStock: event.stocks,
          isLoading: false,
          isWatching: true,
          errorMessage: null,
        ));
        break;
    }
  }

  Future<void> _watchProductUpdated(
    WatchProductUpdatedEvent event,
    Emitter<ProductStocksState> emit,
  ) async {
    if (event.subscriptionId != _watchGeneration) return;

    emit(state.copyWith(
      productStock: event.stock,
      isLoading: false,
      isWatching: true,
      errorMessage: null,
    ));
  }

  Future<void> _watchFailed(
    WatchFailedEvent event,
    Emitter<ProductStocksState> emit,
  ) async {
    if (event.subscriptionId != _watchGeneration) return;

    _watchGeneration++;
    try {
      await _cancelSubscriptions();
    } on Exception catch (error) {
      _emitWatchFailure(emit, '${event.message}\n${error.toString()}');
      return;
    }

    _emitWatchFailure(emit, event.message);
  }

  void _emitWatchFailure(
    Emitter<ProductStocksState> emit,
    String message,
  ) {
    emit(state.copyWith(
      isLoading: false,
      isWatching: false,
      errorMessage: message,
      isSuccess: false,
      successMessage: null,
    ));
  }

  Future<void> _watchDone(
    WatchDoneEvent event,
    Emitter<ProductStocksState> emit,
  ) async {
    if (event.subscriptionId != _watchGeneration) return;

    _watchGeneration++;
    _subscription = null;
    _productSubscription = null;
    emit(state.copyWith(
      isLoading: false,
      isWatching: false,
    ));
  }

  Future<void> _stopWatching(
    Emitter<ProductStocksState> emit,
  ) async {
    _watchGeneration++;
    await _cancelSubscriptions();

    emit(state.copyWith(
      isWatching: false,
      isLoading: false,
    ));
  }

  // =====================================================
  // Statistics
  // =====================================================

  Future<void> _loadStatistics(
    int storeId,
    Emitter<ProductStocksState> emit,
  ) async {
    emit(state.copyWith(
      isLoadingStatistics: true,
      currentStoreId: storeId,
      errorMessage: null,
    ));

    final results = await Future.wait([
      _statisticsUseCases.countProductsInStore(storeId),
      _statisticsUseCases.countLowStocks(storeId: storeId),
      _statisticsUseCases.countOutOfStock(storeId: storeId),
    ]);

    final statistics = results[0].flatMap(
      (total) => results[1].flatMap(
        (low) => results[2].map(
          (out) => (total: total, low: low, out: out),
        ),
      ),
    );

    statistics.fold(
      (error) => _emitError(emit, error),
      (values) {
        emit(state.copyWith(
          totalProducts: values.total,
          lowStockCount: values.low,
          outOfStockCount: values.out,
          isLoadingStatistics: false,
          errorMessage: null,
        ));
      },
    );
  }

  // =====================================================
  // Refresh
  // =====================================================

  Future<void> _refresh(
    Emitter<ProductStocksState> emit,
  ) async {
    if (state.currentStoreId != null) {
      await _loadByStore(
        state.currentStoreId!,
        state.activeOnly,
        emit,
      );

      await _loadStatistics(
        state.currentStoreId!,
        emit,
      );

      return;
    }

    await _loadAll(emit);
  }

  // =====================================================
  // Selection
  // =====================================================

  Future<void> _selectStock(
    ProductStock stock,
    Emitter<ProductStocksState> emit,
  ) async {
    emit(state.copyWith(
      selectedStock: stock,
      errorMessage: null,
    ));
  }

  Future<void> _clearSelection(
    Emitter<ProductStocksState> emit,
  ) async {
    emit(state.copyWith(
      selectedStock: null,
      productStock: null,
    ));
  }

  // =====================================================
  // Clear Error
  // =====================================================

  Future<void> _clearError(
    Emitter<ProductStocksState> emit,
  ) async {
    emit(state.copyWith(
      errorMessage: null,
      isSuccess: false,
      successMessage: null,
    ));
  }

  // =====================================================
  // Dispose
  // =====================================================

  @override
  Future<void> close() async {
    _watchGeneration++;
    await _cancelSubscriptions();
    await super.close();
  }
}
