import 'dart:async';

import 'package:fpdart/fpdart.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/stock_count.dart';
import '../../domain/entities/stock_count_item.dart';
import '../../domain/usecases/stock_count_crud_usecases.dart';
import '../../domain/usecases/stock_count_item_usecases.dart';
import '../../domain/usecases/stock_count_query_usecases.dart';
import '../../domain/usecases/stock_count_statistics_usecases.dart';
import '../../domain/usecases/stock_count_workflow_usecases.dart';
import 'stock_counts_event.dart';
import 'stock_counts_state.dart';

@injectable
class StockCountsBloc extends Bloc<StockCountsEvent, StockCountsState> {
  final StockCountCrudUseCases crud;
  final StockCountQueryUseCases query;
  final StockCountItemUseCases _itemsUseCase;
  final StockCountWorkflowUseCases workflow;
  final StockCountStatisticsUseCases statistics;

  StreamSubscription<List<StockCount>>? _countsSubscription;
  StreamSubscription<StockCount?>? _countSubscription;
  StreamSubscription<List<StockCountItem>>? _itemsSubscription;

  StockCountsBloc({
    required this.crud,
    required this.query,
    required StockCountItemUseCases items,
    required this.workflow,
    required this.statistics,
  }) : _itemsUseCase = items,
       super(const StockCountsState()) {
    on<StockCountsEvent>(
      _onEvent,
      transformer: (events, mapper) => events.asyncExpand(mapper),
    );
  }

  // =====================================================
  // Event Dispatcher
  // =====================================================

  Future<void> _onEvent(
    StockCountsEvent event,
    Emitter<StockCountsState> emit,
  ) async {
    await event.map<Future<void>>(
      // Counts
      loadAll: (_) => _loadAll(emit),
      loadById: (e) => _loadById(e.id, emit),
      loadByNumber: (e) => _loadByNumber(e.countNumber, emit),
      loadDetails: (e) => _loadDetails(e.id, emit),
      loadByStore: (e) => _loadByStore(e.storeId, emit),
      loadByStatus: (e) => _loadByStatus(e.status, emit),
      loadByDateRange: (e) => _loadByDateRange(e, emit),
      create: (e) => _create(e, emit),
      update: (e) => _update(e, emit),
      delete: (e) => _delete(e.id, emit),

      // Watch
      watchAll: (_) => _watchAll(emit),
      watchById: (e) => _watchById(e.id, emit),
      watchByStore: (e) => _watchByStore(e.storeId, emit),
      stopWatching: (_) => _stopWatching(emit),

      // Items
      loadItems: (e) => _loadItems(e.countId, emit),
      watchItems: (e) => _watchItems(e.countId, emit),
      addItem: (e) => _addItem(e, emit),
      updateItem: (e) => _updateItem(e, emit),
      deleteItem: (e) => _deleteItem(e.id, emit),
      deleteAllItems: (e) => _deleteAllItems(e.countId, emit),
      loadItemById: (e) => _loadItemById(e.id, emit),

      // Workflow
      start: (e) => _start(e.countId, e.countedBy, emit),
      complete: (e) => _complete(e.countId, emit),
      approve: (e) => _approve(e.countId, e.approvedBy, emit),
      cancel: (e) => _cancel(e.countId, emit),
      apply: (e) => _apply(e.countId, e.appliedBy, emit),

      // Statistics
      loadStatistics: (e) => _loadStatistics(e.countId, emit),

      // Internal stream events
      countsUpdated: (e) async {
        emit(
          state.copyWith(
            counts: e.counts,
            isLoading: false,
            isWatching: true,
            errorMessage: null,
          ),
        );
      },
      countUpdated: (e) async {
        emit(
          state.copyWith(
            selectedCount: e.count,
            items: e.count?.items ?? state.items,
            isLoading: false,
            isWatching: true,
            errorMessage: null,
          ),
        );
      },
      itemsUpdated: (e) async {
        emit(
          state.copyWith(
            items: e.items,
            isLoading: false,
            isWatching: true,
            errorMessage: null,
          ),
        );
      },
      streamError: (e) async {
        emit(state.copyWith(isLoading: false, errorMessage: e.message));
      },
    );
  }

  // =====================================================
  // Helpers
  // =====================================================

  void _loading(Emitter<StockCountsState> emit) {
    emit(
      state.copyWith(
        isLoading: true,
        errorMessage: null,
        successMessage: null,
        isSuccess: false,
      ),
    );
  }

  void _error(Emitter<StockCountsState> emit, Object error) {
    emit(
      state.copyWith(
        isLoading: false,
        isSaving: false,
        isDeleting: false,
        isSuccess: false,
        errorMessage: error.toString(),
        successMessage: null,
      ),
    );
  }

  void _success(Emitter<StockCountsState> emit, String message) {
    emit(
      state.copyWith(
        isLoading: false,
        isSaving: false,
        isDeleting: false,
        isSuccess: true,
        errorMessage: null,
        successMessage: message,
      ),
    );
  }

  // =====================================================
  // Counts CRUD
  // =====================================================

  Future<void> _loadAll(Emitter<StockCountsState> emit) async {
    _loading(emit);

    final result = await query.getAll();

    result.fold(
      (error) => _error(emit, error),
      (counts) => emit(
        state.copyWith(counts: counts, isLoading: false, errorMessage: null),
      ),
    );
  }

  Future<void> _loadById(int id, Emitter<StockCountsState> emit) async {
    _loading(emit);

    final result = await query.getById(id);

    result.fold(
      (error) => _error(emit, error),
      (count) => emit(
        state.copyWith(
          selectedCount: count,
          isLoading: false,
          errorMessage: null,
        ),
      ),
    );
  }

  Future<void> _loadByNumber(
    String number,
    Emitter<StockCountsState> emit,
  ) async {
    _loading(emit);

    final result = await query.getByNumber(number);

    result.fold(
      (error) => _error(emit, error),
      (count) => emit(
        state.copyWith(
          selectedCount: count,
          isLoading: false,
          errorMessage: null,
        ),
      ),
    );
  }

  Future<void> _loadDetails(int id, Emitter<StockCountsState> emit) async {
    _loading(emit);

    final result = await query.getDetails(id);

    result.fold(
      (error) => _error(emit, error),
      (count) => emit(
        state.copyWith(
          selectedCount: count,
          items: count.items,
          isLoading: false,
          errorMessage: null,
        ),
      ),
    );
  }

  Future<void> _loadByStore(int storeId, Emitter<StockCountsState> emit) async {
    _loading(emit);

    final result = await query.getByStore(storeId);

    result.fold(
      (error) => _error(emit, error),
      (counts) => emit(
        state.copyWith(counts: counts, isLoading: false, errorMessage: null),
      ),
    );
  }

  Future<void> _loadByStatus(
    StockCountStatus status,
    Emitter<StockCountsState> emit,
  ) async {
    _loading(emit);

    final result = await query.getByStatus(status);

    result.fold(
      (error) => _error(emit, error),
      (counts) => emit(
        state.copyWith(counts: counts, isLoading: false, errorMessage: null),
      ),
    );
  }

  Future<void> _loadByDateRange(
    LoadCountsByDateRange event,
    Emitter<StockCountsState> emit,
  ) async {
    _loading(emit);

    final result = await query.getByDateRange(
      startDate: event.startDate,
      endDate: event.endDate,
    );

    result.fold(
      (error) => _error(emit, error),
      (counts) => emit(
        state.copyWith(counts: counts, isLoading: false, errorMessage: null),
      ),
    );
  }

  Future<void> _create(
    CreateCount event,
    Emitter<StockCountsState> emit,
  ) async {
    emit(state.copyWith(isSaving: true, errorMessage: null, isSuccess: false));

    final result = await crud.create(
      countNumber: event.countNumber,
      storeId: event.storeId,
      countDate: event.countDate,
      isBlindCount: event.isBlindCount,
      freezeStock: event.freezeStock,
      note: event.note,
      createdBy: event.createdBy,
    );

    await result.fold((error) async => _error(emit, error), (id) async {
      _success(emit, 'تم إنشاء عملية الجرد بنجاح');
      await _refreshCounts(emit);
    });
  }

  Future<void> _update(
    UpdateCount event,
    Emitter<StockCountsState> emit,
  ) async {
    emit(state.copyWith(isSaving: true, errorMessage: null, isSuccess: false));

    final result = await crud.update(
      id: event.id,
      countNumber: event.countNumber,
      storeId: event.storeId,
      countDate: event.countDate,
      isBlindCount: event.isBlindCount,
      freezeStock: event.freezeStock,
      note: event.note,
    );

    await result.fold((error) async => _error(emit, error), (success) async {
      if (!success) {
        _error(emit, Exception('تعذر تحديث عملية الجرد'));
        return;
      }

      _success(emit, 'تم تحديث عملية الجرد بنجاح');
      await _refreshCounts(emit);
      await _refreshSelectedCount(event.id, emit);
    });
  }

  Future<void> _delete(int id, Emitter<StockCountsState> emit) async {
    emit(
      state.copyWith(isDeleting: true, errorMessage: null, isSuccess: false),
    );

    final result = await crud.delete(id);

    await result.fold((error) async => _error(emit, error), (success) async {
      if (!success) {
        _error(emit, Exception('تعذر حذف عملية الجرد'));
        return;
      }

      emit(
        state.copyWith(
          isDeleting: false,
          isSuccess: true,
          successMessage: 'تم حذف عملية الجرد بنجاح',
          selectedCount: state.selectedCount?.id == id
              ? null
              : state.selectedCount,
          items: state.selectedCount?.id == id ? [] : state.items,
        ),
      );

      await _refreshCounts(emit);
    });
  }

  Future<void> _refreshCounts(Emitter<StockCountsState> emit) async {
    final result = await query.getAll();

    result.fold(
      (error) => _error(emit, error),
      (counts) => emit(
        state.copyWith(
          counts: counts,
          isLoading: false,
          isSaving: false,
          isDeleting: false,
        ),
      ),
    );
  }

  Future<void> _refreshSelectedCount(
    int id,
    Emitter<StockCountsState> emit,
  ) async {
    final result = await query.getDetails(id);

    result.fold(
      (error) => _error(emit, error),
      (count) => emit(
        state.copyWith(
          selectedCount: count,
          items: count.items,
          isLoading: false,
        ),
      ),
    );
  }

  // =====================================================
  // Watch
  // =====================================================

  Future<void> _watchAll(Emitter<StockCountsState> emit) async {
    await _countsSubscription?.cancel();

    emit(state.copyWith(isWatching: true, errorMessage: null));

    _countsSubscription = query.watchAll().listen(
      (counts) {
        if (!isClosed) {
          add(StockCountsEvent.countsUpdated(counts));
        }
      },
      onError: (Object error) {
        if (!isClosed) {
          add(StockCountsEvent.streamError(error.toString()));
        }
      },
    );
  }

  Future<void> _watchById(int id, Emitter<StockCountsState> emit) async {
    await _countSubscription?.cancel();

    emit(state.copyWith(isWatching: true));

    _countSubscription = query
        .watchById(id)
        .listen(
          (count) {
            if (!isClosed) {
              add(StockCountsEvent.countUpdated(count));
            }
          },
          onError: (Object error) {
            if (!isClosed) {
              add(StockCountsEvent.streamError(error.toString()));
            }
          },
        );
  }

  Future<void> _watchByStore(
    int storeId,
    Emitter<StockCountsState> emit,
  ) async {
    await _countsSubscription?.cancel();

    emit(state.copyWith(isWatching: true));

    _countsSubscription = query
        .watchByStore(storeId)
        .listen(
          (counts) {
            if (!isClosed) {
              add(StockCountsEvent.countsUpdated(counts));
            }
          },
          onError: (Object error) {
            if (!isClosed) {
              add(StockCountsEvent.streamError(error.toString()));
            }
          },
        );
  }

  Future<void> _stopWatching(Emitter<StockCountsState> emit) async {
    await _countsSubscription?.cancel();
    await _countSubscription?.cancel();
    await _itemsSubscription?.cancel();

    _countsSubscription = null;
    _countSubscription = null;
    _itemsSubscription = null;

    emit(state.copyWith(isWatching: false));
  }

  // =====================================================
  // Count Items
  // =====================================================

  Future<void> _loadItems(int countId, Emitter<StockCountsState> emit) async {
    _loading(emit);

    final result = await _itemsUseCase.getAll(countId);

    result.fold((error) => _error(emit, error), (items) {
      emit(state.copyWith(items: items, isLoading: false, errorMessage: null));
    });
  }

  Future<void> _watchItems(int countId, Emitter<StockCountsState> emit) async {
    await _itemsSubscription?.cancel();

    emit(state.copyWith(isWatching: true, errorMessage: null));

    _itemsSubscription = _itemsUseCase
        .watch(countId)
        .listen(
          (items) {
            if (!isClosed) {
              add(StockCountsEvent.itemsUpdated(items));
            }
          },
          onError: (Object error) {
            if (!isClosed) {
              add(StockCountsEvent.streamError(error.toString()));
            }
          },
        );
  }

  Future<void> _addItem(
    AddCountItem event,
    Emitter<StockCountsState> emit,
  ) async {
    emit(state.copyWith(isSaving: true, errorMessage: null, isSuccess: false));

    final result = await _itemsUseCase.add(
      countId: event.countId,
      productId: event.productId,
      productUnitId: event.productUnitId,
      unitName: event.unitName,
      conversionFactor: event.conversionFactor,
      systemQuantity: event.systemQuantity,
      countedEnteredQuantity: event.countedEnteredQuantity,
      countedQuantity: event.countedQuantity,
      difference: event.difference,
      unitCost: event.unitCost,
      note: event.note,
    );

    await result.fold((error) async => _error(emit, error), (id) async {
      _success(emit, 'تمت إضافة الصنف إلى الجرد');
      await _refreshItems(event.countId, emit);
    });
  }

  Future<void> _updateItem(
    UpdateCountItem event,
    Emitter<StockCountsState> emit,
  ) async {
    emit(state.copyWith(isSaving: true, errorMessage: null, isSuccess: false));

    final result = await _itemsUseCase.update(
      id: event.id,
      productUnitId: event.productUnitId,
      unitName: event.unitName,
      conversionFactor: event.conversionFactor,
      systemQuantity: event.systemQuantity,
      countedEnteredQuantity: event.countedEnteredQuantity,
      countedQuantity: event.countedQuantity,
      difference: event.difference,
      unitCost: event.unitCost,
      note: event.note,
      countedAt: event.countedAt,
      countedBy: event.countedBy,
    );

    await result.fold((error) async => _error(emit, error), (success) async {
      if (!success) {
        _error(emit, Exception('تعذر تحديث صنف الجرد'));
        return;
      }

      _success(emit, 'تم تحديث صنف الجرد بنجاح');
      await _refreshCounts(emit);

      final countId = state.selectedCount?.id;
      if (countId != null) {
        await _refreshItems(countId, emit);
      }
    });
  }

  Future<void> _deleteItem(int id, Emitter<StockCountsState> emit) async {
    emit(
      state.copyWith(isDeleting: true, errorMessage: null, isSuccess: false),
    );

    final result = await _itemsUseCase.delete(id);

    await result.fold((error) async => _error(emit, error), (success) async {
      if (!success) {
        _error(emit, Exception('تعذر حذف صنف الجرد'));
        return;
      }

      final countId = state.selectedCount?.id;

      emit(
        state.copyWith(
          isDeleting: false,
          isSuccess: true,
          successMessage: 'تم حذف صنف الجرد',
          selectedItem: state.selectedItem?.id == id
              ? null
              : state.selectedItem,
        ),
      );

      if (countId != null) {
        await _refreshItems(countId, emit);
      }
    });
  }

  Future<void> _deleteAllItems(
    int countId,
    Emitter<StockCountsState> emit,
  ) async {
    emit(
      state.copyWith(isDeleting: true, errorMessage: null, isSuccess: false),
    );

    final result = await _itemsUseCase.deleteAll(countId);

    result.fold((error) => _error(emit, error), (success) {
      emit(
        state.copyWith(
          items: [],
          selectedItem: null,
          isDeleting: false,
          isSuccess: true,
          successMessage: 'تم حذف جميع أصناف الجرد',
        ),
      );
    });
  }

  Future<void> _loadItemById(int id, Emitter<StockCountsState> emit) async {
    _loading(emit);

    final result = await _itemsUseCase.getById(id);

    result.fold(
      (error) => _error(emit, error),
      (item) => emit(
        state.copyWith(
          selectedItem: item,
          isLoading: false,
          errorMessage: null,
        ),
      ),
    );
  }

  Future<void> _refreshItems(
    int countId,
    Emitter<StockCountsState> emit,
  ) async {
    final result = await _itemsUseCase.getAll(countId);

    result.fold(
      (error) => _error(emit, error),
      (items) => emit(
        state.copyWith(
          items: items,
          isLoading: false,
          isSaving: false,
          isDeleting: false,
        ),
      ),
    );
  }

  // =====================================================
  // Workflow
  // =====================================================

  Future<void> _start(
    int countId,
    String countedBy,
    Emitter<StockCountsState> emit,
  ) async {
    await _runWorkflow(
      workflow.start(countId: countId, countedBy: countedBy),
      countId,
      'تم بدء عملية الجرد',
      emit,
    );
  }

  Future<void> _complete(int countId, Emitter<StockCountsState> emit) async {
    await _runWorkflow(
      workflow.complete(countId),
      countId,
      'تم إكمال عملية الجرد',
      emit,
    );
  }

  Future<void> _approve(
    int countId,
    String approvedBy,
    Emitter<StockCountsState> emit,
  ) async {
    await _runWorkflow(
      workflow.approve(countId: countId, approvedBy: approvedBy),
      countId,
      'تم اعتماد عملية الجرد',
      emit,
    );
  }

  Future<void> _cancel(int countId, Emitter<StockCountsState> emit) async {
    await _runWorkflow(
      workflow.cancel(countId),
      countId,
      'تم إلغاء عملية الجرد',
      emit,
    );
  }

  Future<void> _apply(
    int countId,
    String appliedBy,
    Emitter<StockCountsState> emit,
  ) async {
    await _runWorkflow(
      workflow.apply(countId: countId, appliedBy: appliedBy),
      countId,
      'تم تطبيق تسويات الجرد على المخزون',
      emit,
    );
  }

  Future<void> _runWorkflow(
    Future<Either<Exception, bool>> operation,
    int countId,
    String message,
    Emitter<StockCountsState> emit,
  ) async {
    emit(state.copyWith(isSaving: true, errorMessage: null, isSuccess: false));

    final result = await operation;

    await result.fold<Future<void>>((error) async => _error(emit, error), (
      success,
    ) async {
      if (success != true) {
        _error(emit, Exception('تعذر تنفيذ العملية'));
        return;
      }

      _success(emit, message);
      await _refreshCounts(emit);
      await _refreshSelectedCount(countId, emit);
    });
  }

  // =====================================================
  // Statistics
  // =====================================================

  Future<void> _loadStatistics(
    int countId,
    Emitter<StockCountsState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    final results = await Future.wait([
      statistics.getTotalItems(countId),
      statistics.getCountedItems(countId),
      statistics.getPendingItems(countId),
    ]);

    Exception? error;
    final totalItems = results[0].fold((e) {
      error ??= e;
      return 0;
    }, (count) => count);
    final countedItems = results[1].fold((e) {
      error ??= e;
      return 0;
    }, (count) => count);
    final pendingItems = results[2].fold((e) {
      error ??= e;
      return 0;
    }, (count) => count);

    if (error != null) {
      _error(emit, error!);
      return;
    }

    emit(
      state.copyWith(
        totalItems: totalItems,
        countedItems: countedItems,
        pendingItems: pendingItems,
        isLoading: false,
        errorMessage: null,
      ),
    );
  }

  // =====================================================
  // Dispose
  // =====================================================

  @override
  Future<void> close() async {
    await _countsSubscription?.cancel();
    await _countSubscription?.cancel();
    await _itemsSubscription?.cancel();

    return super.close();
  }

  Future<Map<int, String>> productNames(int id) => query.productNames(id);

  void recordQuantity(StockCount count, StockCountItem item, double entered) {
    final quantity = entered * item.conversionFactor;
    if (!quantity.isFinite || quantity < 0 || !count.isInProgress) return;
    add(StockCountsEvent.updateItem(
      id: item.id,
      productUnitId: item.productUnitId,
      unitName: item.unitName,
      conversionFactor: item.conversionFactor,
      systemQuantity: item.systemQuantity,
      countedEnteredQuantity: entered,
      countedQuantity: quantity,
      difference: quantity - item.systemQuantity,
      unitCost: item.unitCost,
      note: item.note,
      countedAt: DateTime.now(),
      countedBy: count.countedBy,
    ));
  }
}
