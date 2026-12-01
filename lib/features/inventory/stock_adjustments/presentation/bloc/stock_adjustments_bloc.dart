import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/stock_adjustment.dart';
import '../../domain/entities/stock_adjustment_item.dart';

import '../../domain/usecases/stock_adjustment_crud_usecases.dart';
import '../../domain/usecases/stock_adjustment_query_usecases.dart';
import '../../domain/usecases/stock_adjustment_items_usecases.dart';
import '../../domain/usecases/stock_adjustment_workflow_usecases.dart';

import 'stock_adjustments_event.dart';
import 'stock_adjustments_state.dart';

@injectable
class StockAdjustmentsBloc
    extends Bloc<StockAdjustmentsEvent, StockAdjustmentsState> {
  final StockAdjustmentCrudUseCases _crudUseCases;
  final StockAdjustmentQueryUseCases _queryUseCases;
  final StockAdjustmentItemsUseCases _itemsUseCases;
  final StockAdjustmentWorkflowUseCases _workflowUseCases;

  StreamSubscription<List<StockAdjustment>>? _adjustmentsSubscription;

  StreamSubscription<List<StockAdjustmentItem>>? _itemsSubscription;

  StockAdjustmentsBloc(
    this._crudUseCases,
    this._queryUseCases,
    this._itemsUseCases,
    this._workflowUseCases,
  ) : super(const StockAdjustmentsState()) {
    // ===================================================
    // Adjustment CRUD
    // ===================================================

    on<LoadAll>(_onLoadAll);
    on<LoadById>(_onLoadById);
    on<LoadByNumber>(_onLoadByNumber);
    on<LoadByStore>(_onLoadByStore);
    on<LoadByStatus>(_onLoadByStatus);

    on<CreateAdjustment>(_onCreate);
    on<UpdateAdjustment>(_onUpdate);
    on<DeleteAdjustment>(_onDelete);

    // ===================================================
    // Watch
    // ===================================================

    on<WatchAll>(_onWatchAll);
    on<WatchByStore>(_onWatchByStore);
    on<AdjustmentsChanged>(_onAdjustmentsChanged);

    // ===================================================
    // Items
    // ===================================================

    on<LoadItems>(_onLoadItems);
    on<WatchItems>(_onWatchItems);
    on<ItemsChanged>(_onItemsChanged);

    on<AddItem>(_onAddItem);
    on<UpdateItem>(_onUpdateItem);
    on<DeleteItem>(_onDeleteItem);
    on<ReplaceItems>(_onReplaceItems);

    // ===================================================
    // Workflow
    // ===================================================

    on<ApproveAdjustment>(_onApprove);
    on<ApplyAdjustment>(_onApply);
    on<CancelAdjustment>(_onCancel);

    // ===================================================
    // UI
    // ===================================================

    on<ClearSelected>(_onClearSelected);
    on<ClearMessages>(_onClearMessages);
    on<StreamError>(_onStreamError);
  }

  // =====================================================
  // Helpers
  // =====================================================

  void _setError(
    Emitter<StockAdjustmentsState> emit,
    Exception error,
  ) {
    emit(
      state.copyWith(
        isLoading: false,
        isSaving: false,
        isDeleting: false,
        isProcessing: false,
        errorMessage: error.toString(),
        successMessage: null,
      ),
    );
  }

  void _setSuccess(
    Emitter<StockAdjustmentsState> emit,
    String message,
  ) {
    emit(
      state.copyWith(
        isLoading: false,
        isSaving: false,
        isDeleting: false,
        isProcessing: false,
        errorMessage: null,
        successMessage: message,
      ),
    );
  }

  Future<void> _reloadAll() async {
    add(const StockAdjustmentsEvent.loadAll());
  }

  Future<void> _reloadSelected(int id) async {
    add(StockAdjustmentsEvent.loadById(id));
  }

  // =====================================================
  // Load All
  // =====================================================

  Future<void> _onLoadAll(
    LoadAll event,
    Emitter<StockAdjustmentsState> emit,
  ) async {
    emit(
      state.copyWith(
        isLoading: true,
        errorMessage: null,
      ),
    );

    final result = await _queryUseCases.getAll();

    result.match(
      (error) => _setError(emit, error),
      (adjustments) {
        emit(
          state.copyWith(
            isLoading: false,
            adjustments: adjustments,
            errorMessage: null,
          ),
        );
      },
    );
  }

  // =====================================================
  // Load By ID
  // =====================================================

  Future<void> _onLoadById(
    LoadById event,
    Emitter<StockAdjustmentsState> emit,
  ) async {
    emit(
      state.copyWith(
        isLoading: true,
        errorMessage: null,
      ),
    );

    final result = await _queryUseCases.getById(event.id);

    result.match(
      (error) => _setError(emit, error),
      (adjustment) {
        if (adjustment == null) {
          emit(
            state.copyWith(
              isLoading: false,
              selectedAdjustment: null,
              items: [],
              errorMessage: 'التسوية غير موجودة',
            ),
          );
          return;
        }

        emit(
          state.copyWith(
            isLoading: false,
            selectedAdjustment: adjustment,
            items: adjustment.items,
            errorMessage: null,
          ),
        );
      },
    );
  }

  // =====================================================
  // Load By Number
  // =====================================================

  Future<void> _onLoadByNumber(
    LoadByNumber event,
    Emitter<StockAdjustmentsState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));

    final result = await _queryUseCases.getByNumber(
      event.number,
    );

    result.match(
      (error) => _setError(emit, error),
      (adjustment) {
        if (adjustment == null) {
          emit(
            state.copyWith(
              isLoading: false,
              selectedAdjustment: null,
              items: [],
              errorMessage: 'رقم التسوية غير موجود',
            ),
          );
          return;
        }

        emit(
          state.copyWith(
            isLoading: false,
            selectedAdjustment: adjustment,
            items: adjustment.items,
            errorMessage: null,
          ),
        );
      },
    );
  }

  // =====================================================
  // Load By Store
  // =====================================================

  Future<void> _onLoadByStore(
    LoadByStore event,
    Emitter<StockAdjustmentsState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));

    final result = await _queryUseCases.getByStore(
      event.storeId,
    );

    result.match(
      (error) => _setError(emit, error),
      (adjustments) {
        emit(
          state.copyWith(
            isLoading: false,
            adjustments: adjustments,
            errorMessage: null,
          ),
        );
      },
    );
  }

  // =====================================================
  // Load By Status
  // =====================================================

  Future<void> _onLoadByStatus(
    LoadByStatus event,
    Emitter<StockAdjustmentsState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));

    final result = await _queryUseCases.getByStatus(
      event.status,
    );

    result.match(
      (error) => _setError(emit, error),
      (adjustments) {
        emit(
          state.copyWith(
            isLoading: false,
            adjustments: adjustments,
            errorMessage: null,
          ),
        );
      },
    );
  }

  // =====================================================
  // Create
  // =====================================================

  Future<void> _onCreate(
    CreateAdjustment event,
    Emitter<StockAdjustmentsState> emit,
  ) async {
    emit(
      state.copyWith(
        isSaving: true,
        errorMessage: null,
        successMessage: null,
      ),
    );

    final result = await _crudUseCases.create(
      event.adjustment,
    );

    await result.match(
      (error) async => _setError(emit, error),
      (id) async {
        _setSuccess(emit, 'تم إنشاء التسوية بنجاح');
        await _reloadAll();
        await _reloadSelected(id);
      },
    );
  }

  // =====================================================
  // Update
  // =====================================================

  Future<void> _onUpdate(
    UpdateAdjustment event,
    Emitter<StockAdjustmentsState> emit,
  ) async {
    emit(state.copyWith(isSaving: true));

    final result = await _crudUseCases.update(
      event.adjustment,
    );

    result.match(
      (error) => _setError(emit, error),
      (updated) {
        if (!updated) {
          emit(
            state.copyWith(
              isSaving: false,
              errorMessage: 'تعذر تعديل التسوية',
            ),
          );
          return;
        }

        _setSuccess(emit, 'تم تحديث التسوية بنجاح');
        add(
          StockAdjustmentsEvent.loadById(
            event.adjustment.id,
          ),
        );
        _reloadAll();
      },
    );
  }

  // =====================================================
  // Delete
  // =====================================================

  Future<void> _onDelete(
    DeleteAdjustment event,
    Emitter<StockAdjustmentsState> emit,
  ) async {
    emit(state.copyWith(isDeleting: true));

    final result = await _crudUseCases.delete(
      event.id,
    );

    result.match(
      (error) => _setError(emit, error),
      (deleted) {
        if (deleted == 0) {
          emit(
            state.copyWith(
              isDeleting: false,
              errorMessage: 'تعذر حذف التسوية',
            ),
          );
          return;
        }

        emit(
          state.copyWith(
            isDeleting: false,
            selectedAdjustment: state.selectedAdjustment?.id == event.id
                ? null
                : state.selectedAdjustment,
            items: state.selectedAdjustment?.id == event.id ? [] : state.items,
            successMessage: 'تم حذف التسوية بنجاح',
            errorMessage: null,
          ),
        );

        _reloadAll();
      },
    );
  }

  // =====================================================
  // Watch All
  // =====================================================

  Future<void> _onWatchAll(
    WatchAll event,
    Emitter<StockAdjustmentsState> emit,
  ) async {
    await _adjustmentsSubscription?.cancel();

    emit(
      state.copyWith(
        isWatching: true,
        isLoading: true,
        errorMessage: null,
      ),
    );

    _adjustmentsSubscription = _queryUseCases.watchAll().listen(
      (adjustments) {
        if (!isClosed) {
          add(
            StockAdjustmentsEvent.adjustmentsChanged(
              adjustments,
            ),
          );
        }
      },
      onError: (error) {
        if (!isClosed) {
          add(
            StockAdjustmentsEvent.streamError(
              error.toString(),
            ),
          );
        }
      },
    );
  }

  // =====================================================
  // Watch By Store
  // =====================================================

  Future<void> _onWatchByStore(
    WatchByStore event,
    Emitter<StockAdjustmentsState> emit,
  ) async {
    await _adjustmentsSubscription?.cancel();

    emit(
      state.copyWith(
        isWatching: true,
        isLoading: true,
        errorMessage: null,
      ),
    );

    _adjustmentsSubscription =
        _queryUseCases.watchByStore(event.storeId).listen(
      (adjustments) {
        if (!isClosed) {
          add(
            StockAdjustmentsEvent.adjustmentsChanged(
              adjustments,
            ),
          );
        }
      },
      onError: (error) {
        if (!isClosed) {
          add(
            StockAdjustmentsEvent.streamError(
              error.toString(),
            ),
          );
        }
      },
    );
  }

  // =====================================================
  // Adjustments Changed
  // =====================================================

  void _onAdjustmentsChanged(
    AdjustmentsChanged event,
    Emitter<StockAdjustmentsState> emit,
  ) {
    emit(
      state.copyWith(
        isLoading: false,
        isWatching: true,
        adjustments: event.adjustments,
        errorMessage: null,
      ),
    );
  }

  // =====================================================
  // Load Items
  // =====================================================

  Future<void> _onLoadItems(
    LoadItems event,
    Emitter<StockAdjustmentsState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));

    final result = await _itemsUseCases.getItems(
      event.adjustmentId,
    );

    result.match(
      (error) => _setError(emit, error),
      (items) {
        emit(
          state.copyWith(
            isLoading: false,
            items: items,
            errorMessage: null,
          ),
        );
      },
    );
  }

  // =====================================================
  // Watch Items
  // =====================================================

  Future<void> _onWatchItems(
    WatchItems event,
    Emitter<StockAdjustmentsState> emit,
  ) async {
    await _itemsSubscription?.cancel();

    _itemsSubscription = _itemsUseCases.watchItems(event.adjustmentId).listen(
      (items) {
        if (!isClosed) {
          add(
            StockAdjustmentsEvent.itemsChanged(items),
          );
        }
      },
      onError: (error) {
        if (!isClosed) {
          add(
            StockAdjustmentsEvent.streamError(
              error.toString(),
            ),
          );
        }
      },
    );
  }

  // =====================================================
  // Items Changed
  // =====================================================

  void _onItemsChanged(
    ItemsChanged event,
    Emitter<StockAdjustmentsState> emit,
  ) {
    emit(
      state.copyWith(
        items: event.items,
        selectedAdjustment: state.selectedAdjustment?.copyWith(
          items: event.items,
        ),
      ),
    );
  }

  // =====================================================
  // Add Item
  // =====================================================

  Future<void> _onAddItem(
    AddItem event,
    Emitter<StockAdjustmentsState> emit,
  ) async {
    emit(state.copyWith(isSaving: true));

    final result = await _itemsUseCases.add(
      event.item,
    );

    result.match(
      (error) => _setError(emit, error),
      (id) {
        _setSuccess(emit, 'تمت إضافة المنتج للتسوية');

        add(
          StockAdjustmentsEvent.loadItems(
            event.item.adjustmentId,
          ),
        );
      },
    );
  }

  // =====================================================
  // Update Item
  // =====================================================

  Future<void> _onUpdateItem(
    UpdateItem event,
    Emitter<StockAdjustmentsState> emit,
  ) async {
    emit(state.copyWith(isSaving: true));

    final result = await _itemsUseCases.update(
      event.item,
    );

    result.match(
      (error) => _setError(emit, error),
      (updated) {
        if (!updated) {
          emit(
            state.copyWith(
              isSaving: false,
              errorMessage: 'تعذر تعديل عنصر التسوية',
            ),
          );
          return;
        }

        _setSuccess(emit, 'تم تحديث عنصر التسوية');

        add(
          StockAdjustmentsEvent.loadItems(
            event.item.adjustmentId,
          ),
        );
      },
    );
  }

  // =====================================================
  // Delete Item
  // =====================================================

  Future<void> _onDeleteItem(
    DeleteItem event,
    Emitter<StockAdjustmentsState> emit,
  ) async {
    emit(state.copyWith(isDeleting: true));

    final result = await _itemsUseCases.delete(
      event.itemId,
    );

    result.match(
      (error) => _setError(emit, error),
      (deleted) {
        if (deleted == 0) {
          emit(
            state.copyWith(
              isDeleting: false,
              errorMessage: 'تعذر حذف عنصر التسوية',
            ),
          );
          return;
        }

        _setSuccess(emit, 'تم حذف عنصر التسوية');

        final adjustmentId = state.selectedAdjustment?.id;

        if (adjustmentId != null) {
          add(
            StockAdjustmentsEvent.loadItems(
              adjustmentId,
            ),
          );
        }
      },
    );
  }

  // =====================================================
  // Replace Items
  // =====================================================

  Future<void> _onReplaceItems(
    ReplaceItems event,
    Emitter<StockAdjustmentsState> emit,
  ) async {
    emit(state.copyWith(isSaving: true));

    final result = await _itemsUseCases.replace(
      adjustmentId: event.adjustmentId,
      items: event.items,
    );

    result.match(
      (error) => _setError(emit, error),
      (_) {
        _setSuccess(emit, 'تم تحديث جميع عناصر التسوية');

        add(
          StockAdjustmentsEvent.loadItems(
            event.adjustmentId,
          ),
        );
      },
    );
  }

  // =====================================================
  // Approve
  // =====================================================

  Future<void> _onApprove(
    ApproveAdjustment event,
    Emitter<StockAdjustmentsState> emit,
  ) async {
    emit(state.copyWith(isProcessing: true));

    final result = await _workflowUseCases.approve(
      id: event.id,
      approvedBy: event.approvedBy,
    );

    result.match(
      (error) => _setError(emit, error),
      (approved) {
        if (!approved) {
          emit(
            state.copyWith(
              isProcessing: false,
              errorMessage: 'تعذر اعتماد التسوية',
            ),
          );
          return;
        }

        _setSuccess(emit, 'تم اعتماد التسوية بنجاح');

        _reloadAll();
        _reloadSelected(event.id);
      },
    );
  }

  // =====================================================
  // Apply
  // =====================================================

  Future<void> _onApply(
    ApplyAdjustment event,
    Emitter<StockAdjustmentsState> emit,
  ) async {
    emit(state.copyWith(isProcessing: true));

    final result = await _workflowUseCases.apply(
      id: event.id,
      appliedBy: event.appliedBy,
    );

    result.match(
      (error) => _setError(emit, error),
      (applied) {
        if (!applied) {
          emit(
            state.copyWith(
              isProcessing: false,
              errorMessage: 'تعذر تطبيق التسوية',
            ),
          );
          return;
        }

        _setSuccess(emit, 'تم تطبيق التسوية');

        _reloadAll();
        _reloadSelected(event.id);
      },
    );
  }

  // =====================================================
  // Cancel
  // =====================================================

  Future<void> _onCancel(
    CancelAdjustment event,
    Emitter<StockAdjustmentsState> emit,
  ) async {
    emit(state.copyWith(isProcessing: true));

    final result = await _workflowUseCases.cancel(
      event.id,
    );

    result.match(
      (error) => _setError(emit, error),
      (cancelled) {
        if (!cancelled) {
          emit(
            state.copyWith(
              isProcessing: false,
              errorMessage: 'تعذر إلغاء التسوية',
            ),
          );
          return;
        }

        _setSuccess(emit, 'تم إلغاء التسوية');

        _reloadAll();
        _reloadSelected(event.id);
      },
    );
  }

  // =====================================================
  // Clear Selected
  // =====================================================

  Future<void> _onClearSelected(
    ClearSelected event,
    Emitter<StockAdjustmentsState> emit,
  ) async {
    await _itemsSubscription?.cancel();
    _itemsSubscription = null;

    emit(
      state.copyWith(
        selectedAdjustment: null,
        items: [],
        isLoading: false,
      ),
    );
  }

  // =====================================================
  // Clear Messages
  // =====================================================

  void _onClearMessages(
    ClearMessages event,
    Emitter<StockAdjustmentsState> emit,
  ) {
    emit(
      state.copyWith(
        errorMessage: null,
        successMessage: null,
      ),
    );
  }

  // =====================================================
  // Stream Error
  // =====================================================

  void _onStreamError(
    StreamError event,
    Emitter<StockAdjustmentsState> emit,
  ) {
    emit(
      state.copyWith(
        isLoading: false,
        errorMessage: event.message,
      ),
    );
  }

  // =====================================================
  // Close
  // =====================================================

  @override
  Future<void> close() async {
    await _adjustmentsSubscription?.cancel();
    await _itemsSubscription?.cancel();

    return super.close();
  }
}
