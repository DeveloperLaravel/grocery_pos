import 'dart:async';

import 'package:fpdart/fpdart.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/usecases/stock_transfer_crud_usecases.dart';
import '../../domain/usecases/stock_transfer_workflow_usecases.dart';
import '../../domain/usecases/stock_transfer_query_usecases.dart';
import '../../domain/usecases/stock_transfer_statistics_usecases.dart';

import 'stock_transfers_event.dart';
import 'stock_transfers_state.dart';

@injectable
class StockTransfersBloc
    extends Bloc<StockTransfersEvent, StockTransfersState> {
  // =====================================================
  // Use Cases
  // =====================================================

  final CreateStockTransferUseCase _createTransfer;
  final AddStockTransferItemUseCase _addItem;
  final UpdateStockTransferItemUseCase _updateItem;
  final RemoveStockTransferItemUseCase _removeItem;
  final DeleteDraftStockTransferUseCase _deleteDraft;

  final ApproveStockTransferUseCase _approveTransfer;
  final ShipStockTransferUseCase _shipTransfer;
  final ReceiveStockTransferItemUseCase _receiveItem;
  final CancelStockTransferUseCase _cancelTransfer;

  final GetAllStockTransfersUseCase _getAll;
  final GetStockTransferByIdUseCase _getById;
  final GetStockTransferByNumberUseCase _getByNumber;
  final GetStockTransferItemsUseCase _getItems;
  final GetStockTransfersByStatusUseCase _getByStatus;
  final GetStockTransfersByStoreUseCase _getByStore;

  final WatchAllStockTransfersUseCase _watchAll;
  final WatchStockTransfersByStatusUseCase _watchByStatus;
  final WatchStockTransferItemsUseCase _watchItems;

  final CountStockTransfersUseCase _countAll;
  final CountStockTransfersByStatusUseCase _countByStatus;

  // =====================================================
  // Stream Subscriptions
  // =====================================================

  StreamSubscription? _transfersSubscription;
  StreamSubscription? _itemsSubscription;

  // =====================================================
  // Constructor
  // =====================================================

  StockTransfersBloc({
    required CreateStockTransferUseCase createTransfer,
    required AddStockTransferItemUseCase addItem,
    required UpdateStockTransferItemUseCase updateItem,
    required RemoveStockTransferItemUseCase removeItem,
    required DeleteDraftStockTransferUseCase deleteDraft,
    required ApproveStockTransferUseCase approveTransfer,
    required ShipStockTransferUseCase shipTransfer,
    required ReceiveStockTransferItemUseCase receiveItem,
    required CancelStockTransferUseCase cancelTransfer,
    required GetAllStockTransfersUseCase getAll,
    required GetStockTransferByIdUseCase getById,
    required GetStockTransferByNumberUseCase getByNumber,
    required GetStockTransferItemsUseCase getItems,
    required GetStockTransfersByStatusUseCase getByStatus,
    required GetStockTransfersByStoreUseCase getByStore,
    required WatchAllStockTransfersUseCase watchAll,
    required WatchStockTransfersByStatusUseCase watchByStatus,
    required WatchStockTransferItemsUseCase watchItems,
    required CountStockTransfersUseCase countAll,
    required CountStockTransfersByStatusUseCase countByStatus,
  })  : _createTransfer = createTransfer,
        _addItem = addItem,
        _updateItem = updateItem,
        _removeItem = removeItem,
        _deleteDraft = deleteDraft,
        _approveTransfer = approveTransfer,
        _shipTransfer = shipTransfer,
        _receiveItem = receiveItem,
        _cancelTransfer = cancelTransfer,
        _getAll = getAll,
        _getById = getById,
        _getByNumber = getByNumber,
        _getItems = getItems,
        _getByStatus = getByStatus,
        _getByStore = getByStore,
        _watchAll = watchAll,
        _watchByStatus = watchByStatus,
        _watchItems = watchItems,
        _countAll = countAll,
        _countByStatus = countByStatus,
        super(const StockTransfersState()) {
    on<StockTransfersEvent>(_onEvent);
  }

  // =====================================================
  // Main Event Handler
  // =====================================================

  Future<void> _onEvent(
    StockTransfersEvent event,
    Emitter<StockTransfersState> emit,
  ) async {
    switch (event) {
      // =================================================
      // Queries
      // =================================================

      case LoadAllTransfersEvent():
        await _loadAll(emit);

      case LoadTransferByIdEvent(:final id):
        await _loadById(id, emit);

      case LoadTransferByNumberEvent(:final number):
        await _loadByNumber(number, emit);

      case LoadTransferItemsEvent(:final transferId):
        await _loadItems(transferId, emit);

      case LoadTransfersByStatusEvent(:final status):
        await _loadByStatus(status, emit);

      case LoadTransfersByStoreEvent(:final storeId):
        await _loadByStore(storeId, emit);

      // =================================================
      // CRUD
      // =================================================

      case CreateTransferEvent(
          :final transferNumber,
          :final fromStoreId,
          :final toStoreId,
          :final transferDate,
          :final expectedArrivalDate,
          :final note,
          :final createdBy,
        ):
        await _create(
          transferNumber: transferNumber,
          fromStoreId: fromStoreId,
          toStoreId: toStoreId,
          transferDate: transferDate,
          expectedArrivalDate: expectedArrivalDate,
          note: note,
          createdBy: createdBy,
          emit: emit,
        );

      case AddTransferItemEvent(
          :final transferId,
          :final productId,
          :final productUnitId,
          :final unitName,
          :final enteredQuantity,
          :final conversionFactor,
          :final unitCost,
          :final note,
        ):
        await _addTransferItem(
          transferId: transferId,
          productId: productId,
          productUnitId: productUnitId,
          unitName: unitName,
          enteredQuantity: enteredQuantity,
          conversionFactor: conversionFactor,
          unitCost: unitCost,
          note: note,
          emit: emit,
        );

      case UpdateTransferItemEvent(
          :final itemId,
          :final enteredQuantity,
          :final unitCost,
          :final note,
        ):
        await _updateTransferItem(
          itemId: itemId,
          enteredQuantity: enteredQuantity,
          unitCost: unitCost,
          note: note,
          emit: emit,
        );

      case RemoveTransferItemEvent(:final itemId):
        await _removeTransferItem(itemId, emit);

      case DeleteDraftTransferEvent(:final transferId):
        await _deleteDraftTransfer(transferId, emit);

      // =================================================
      // Workflow
      // =================================================

      case ApproveTransferEvent(
          :final transferId,
          :final approvedBy,
        ):
        await _approve(
          transferId: transferId,
          approvedBy: approvedBy,
          emit: emit,
        );

      case ShipTransferEvent(
          :final transferId,
          :final shippedBy,
          :final shippedAt,
        ):
        await _ship(
          transferId: transferId,
          shippedBy: shippedBy,
          shippedAt: shippedAt,
          emit: emit,
        );

      case ReceiveTransferItemEvent(
          :final itemId,
          :final receivedEnteredQuantity,
          :final receivedBy,
          :final receivedAt,
          :final note,
        ):
        await _receive(
          itemId: itemId,
          receivedEnteredQuantity: receivedEnteredQuantity,
          receivedBy: receivedBy,
          receivedAt: receivedAt,
          note: note,
          emit: emit,
        );

      case CancelTransferEvent(:final transferId):
        await _cancel(transferId, emit);

      // =================================================
      // Watch
      // =================================================

      case WatchAllTransfersEvent():
        await _startWatchAll();

      case WatchTransfersByStatusEvent(:final status):
        await _startWatchByStatus(status);

      case WatchTransferItemsEvent(:final transferId):
        await _startWatchItems(transferId);

      case StopWatchingTransfersEvent():
        await _stopWatching();

      // =================================================
      // Stream Updates
      // =================================================

      case TransfersUpdatedEvent(:final transfers):
        emit(state.copyWith(
          transfers: transfers,
          isLoading: false,
          errorMessage: null,
        ));

      case TransferItemsUpdatedEvent(:final items):
        emit(state.copyWith(
          items: items,
          isLoading: false,
          errorMessage: null,
        ));

      case TransferStreamErrorEvent(:final message):
        emit(state.copyWith(
          isLoading: false,
          errorMessage: message,
        ));

      // =================================================
      // Statistics
      // =================================================

      case CountTransfersEvent():
        await _countTransfers(emit);

      case CountTransfersByStatusEvent(:final status):
        await _countTransfersByStatus(status, emit);

      // =================================================
      // UI
      // =================================================

      case ClearTransferMessagesEvent():
        emit(state.copyWith(
          errorMessage: null,
          successMessage: null,
        ));
    }
  }

  // =====================================================
  // Queries
  // =====================================================

  Future<void> _loadAll(
    Emitter<StockTransfersState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    final result = await _getAll.run();

    result.fold(
      (error) => emit(state.copyWith(
        isLoading: false,
        errorMessage: error.toString(),
      )),
      (transfers) => emit(state.copyWith(
        isLoading: false,
        transfers: transfers,
        errorMessage: null,
      )),
    );
  }

  Future<void> _loadById(
    int id,
    Emitter<StockTransfersState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    final result = await _getById.run(id);

    result.fold(
      (error) => emit(state.copyWith(
        isLoading: false,
        errorMessage: error.toString(),
      )),
      (transfer) => emit(state.copyWith(
        isLoading: false,
        selectedTransfer: transfer,
        items: transfer?.items ?? [],
      )),
    );
  }

  Future<void> _loadByNumber(
    String number,
    Emitter<StockTransfersState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    final result = await _getByNumber.run(number);

    result.fold(
      (error) => emit(state.copyWith(
        isLoading: false,
        errorMessage: error.toString(),
      )),
      (transfer) => emit(state.copyWith(
        isLoading: false,
        selectedTransfer: transfer,
        items: transfer?.items ?? [],
      )),
    );
  }

  Future<void> _loadItems(
    int transferId,
    Emitter<StockTransfersState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    final result = await _getItems.run(transferId);

    result.fold(
      (error) => emit(state.copyWith(
        isLoading: false,
        errorMessage: error.toString(),
      )),
      (items) => emit(state.copyWith(
        isLoading: false,
        items: items,
      )),
    );
  }

  Future<void> _loadByStatus(
    String status,
    Emitter<StockTransfersState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      selectedStatus: status,
      errorMessage: null,
    ));

    final result = await _getByStatus.run(status);

    result.fold(
      (error) => emit(state.copyWith(
        isLoading: false,
        errorMessage: error.toString(),
      )),
      (transfers) => emit(state.copyWith(
        isLoading: false,
        transfers: transfers,
      )),
    );
  }

  Future<void> _loadByStore(
    int storeId,
    Emitter<StockTransfersState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    final result = await _getByStore.run(storeId);

    result.fold(
      (error) => emit(state.copyWith(
        isLoading: false,
        errorMessage: error.toString(),
      )),
      (transfers) => emit(state.copyWith(
        isLoading: false,
        transfers: transfers,
      )),
    );
  }

  // =====================================================
  // CRUD
  // =====================================================

  Future<void> _create({
    required String transferNumber,
    required int fromStoreId,
    required int toStoreId,
    required DateTime transferDate,
    DateTime? expectedArrivalDate,
    String? note,
    int? createdBy,
    required Emitter<StockTransfersState> emit,
  }) async {
    emit(state.copyWith(isSubmitting: true, errorMessage: null));

    final result = await _createTransfer.run(
      transferNumber: transferNumber,
      fromStoreId: fromStoreId,
      toStoreId: toStoreId,
      transferDate: transferDate,
      expectedArrivalDate: expectedArrivalDate,
      note: note,
      createdBy: createdBy,
    );

    result.fold(
      (error) => emit(state.copyWith(
        isSubmitting: false,
        errorMessage: error.toString(),
      )),
      (id) {
        emit(state.copyWith(
          isSubmitting: false,
          successMessage: 'تم إنشاء التحويل بنجاح',
        ));
        add(const StockTransfersEvent.loadAll());
        add(StockTransfersEvent.loadById(id));
      },
    );
  }

  Future<void> _addTransferItem({
    required int transferId,
    required int productId,
    int? productUnitId,
    required String unitName,
    required double enteredQuantity,
    required double conversionFactor,
    required double unitCost,
    String? note,
    required Emitter<StockTransfersState> emit,
  }) async {
    emit(state.copyWith(isSubmitting: true, errorMessage: null));

    final result = await _addItem.run(
      transferId: transferId,
      productId: productId,
      productUnitId: productUnitId,
      unitName: unitName,
      enteredQuantity: enteredQuantity,
      conversionFactor: conversionFactor,
      unitCost: unitCost,
      note: note,
    );

    result.fold(
      (error) => emit(state.copyWith(
        isSubmitting: false,
        errorMessage: error.toString(),
      )),
      (_) {
        emit(state.copyWith(
          isSubmitting: false,
          successMessage: 'تمت إضافة المنتج للتحويل',
        ));
        add(StockTransfersEvent.loadItems(transferId));
      },
    );
  }

  Future<void> _updateTransferItem({
    required int itemId,
    required double enteredQuantity,
    required double unitCost,
    String? note,
    required Emitter<StockTransfersState> emit,
  }) async {
    emit(state.copyWith(isSubmitting: true, errorMessage: null));

    final result = await _updateItem.run(
      itemId: itemId,
      enteredQuantity: enteredQuantity,
      unitCost: unitCost,
      note: note,
    );

    result.fold(
      (error) => emit(state.copyWith(
        isSubmitting: false,
        errorMessage: error.toString(),
      )),
      (success) {
        emit(state.copyWith(
          isSubmitting: false,
          successMessage:
              success ? 'تم تحديث المنتج بنجاح' : 'لم يتم تحديث المنتج',
        ));
        if (success && state.selectedTransfer != null) {
          add(StockTransfersEvent.loadItems(
            state.selectedTransfer!.id,
          ));
        }
      },
    );
  }

  Future<void> _removeTransferItem(
    int itemId,
    Emitter<StockTransfersState> emit,
  ) async {
    emit(state.copyWith(isSubmitting: true, errorMessage: null));

    final result = await _removeItem.run(itemId);

    result.fold(
      (error) => emit(state.copyWith(
        isSubmitting: false,
        errorMessage: error.toString(),
      )),
      (success) {
        emit(state.copyWith(
          isSubmitting: false,
          successMessage:
              success ? 'تم حذف المنتج من التحويل' : 'تعذر حذف المنتج',
        ));
        if (success && state.selectedTransfer != null) {
          add(StockTransfersEvent.loadItems(
            state.selectedTransfer!.id,
          ));
        }
      },
    );
  }

  Future<void> _deleteDraftTransfer(
    int transferId,
    Emitter<StockTransfersState> emit,
  ) async {
    emit(state.copyWith(isSubmitting: true, errorMessage: null));

    final result = await _deleteDraft.run(transferId);

    result.fold(
      (error) => emit(state.copyWith(
        isSubmitting: false,
        errorMessage: error.toString(),
      )),
      (success) {
        emit(state.copyWith(
          isSubmitting: false,
          selectedTransfer: null,
          items: [],
          successMessage:
              success ? 'تم حذف مسودة التحويل' : 'لم يتم حذف التحويل',
        ));
        if (success) add(const StockTransfersEvent.loadAll());
      },
    );
  }

  // =====================================================
  // Workflow
  // =====================================================

  Future<void> _approve({
    required int transferId,
    int? approvedBy,
    required Emitter<StockTransfersState> emit,
  }) async {
    emit(state.copyWith(isSubmitting: true, errorMessage: null));

    final result = await _approveTransfer.run(
      transferId: transferId,
      approvedBy: approvedBy,
    );

    _handleWorkflowResult(
      result,
      emit,
      'تم اعتماد التحويل بنجاح',
      transferId,
    );
  }

  Future<void> _ship({
    required int transferId,
    int? shippedBy,
    DateTime? shippedAt,
    required Emitter<StockTransfersState> emit,
  }) async {
    emit(state.copyWith(isSubmitting: true, errorMessage: null));

    final result = await _shipTransfer.run(
      transferId: transferId,
      shippedBy: shippedBy,
      shippedAt: shippedAt,
    );

    _handleWorkflowResult(
      result,
      emit,
      'تم إرسال التحويل بنجاح',
      transferId,
    );
  }

  Future<void> _receive({
    required int itemId,
    required double receivedEnteredQuantity,
    int? receivedBy,
    DateTime? receivedAt,
    String? note,
    required Emitter<StockTransfersState> emit,
  }) async {
    emit(state.copyWith(isSubmitting: true, errorMessage: null));

    final result = await _receiveItem.run(
      itemId: itemId,
      receivedEnteredQuantity: receivedEnteredQuantity,
      receivedBy: receivedBy,
      receivedAt: receivedAt,
      note: note,
    );

    result.fold(
      (error) => emit(state.copyWith(
        isSubmitting: false,
        errorMessage: error.toString(),
      )),
      (_) {
        emit(state.copyWith(
          isSubmitting: false,
          successMessage: 'تم استلام الكمية بنجاح',
        ));

        if (state.selectedTransfer != null) {
          add(StockTransfersEvent.loadById(
            state.selectedTransfer!.id,
          ));
          add(StockTransfersEvent.loadItems(
            state.selectedTransfer!.id,
          ));
        }

        add(const StockTransfersEvent.loadAll());
      },
    );
  }

  Future<void> _cancel(
    int transferId,
    Emitter<StockTransfersState> emit,
  ) async {
    emit(state.copyWith(isSubmitting: true, errorMessage: null));

    final result = await _cancelTransfer.run(transferId);

    _handleWorkflowResult(
      result,
      emit,
      'تم إلغاء التحويل بنجاح',
      transferId,
    );
  }

  void _handleWorkflowResult(
    Either<Exception, Unit> result,
    Emitter<StockTransfersState> emit,
    String message,
    int transferId,
  ) {
    result.fold(
      (error) => emit(state.copyWith(
        isSubmitting: false,
        errorMessage: error.toString(),
      )),
      (_) {
        emit(state.copyWith(
          isSubmitting: false,
          successMessage: message,
        ));

        add(StockTransfersEvent.loadById(transferId));
        add(const StockTransfersEvent.loadAll());
      },
    );
  }

  // =====================================================
  // Watch
  // =====================================================

  Future<void> _startWatchAll() async {
    await _cancelTransfersSubscription();

    _transfersSubscription = _watchAll.run().listen(
      (transfers) {
        if (!isClosed) {
          add(StockTransfersEvent.transfersUpdated(transfers));
        }
      },
      onError: (Object error) {
        if (!isClosed) {
          add(StockTransfersEvent.streamError(error.toString()));
        }
      },
    );
  }

  Future<void> _startWatchByStatus(String status) async {
    await _cancelTransfersSubscription();

    _transfersSubscription = _watchByStatus.run(status).listen(
      (transfers) {
        if (!isClosed) {
          add(StockTransfersEvent.transfersUpdated(transfers));
        }
      },
      onError: (Object error) {
        if (!isClosed) {
          add(StockTransfersEvent.streamError(error.toString()));
        }
      },
    );
  }

  Future<void> _startWatchItems(int transferId) async {
    await _cancelItemsSubscription();

    _itemsSubscription = _watchItems.run(transferId).listen(
      (items) {
        if (!isClosed) {
          add(StockTransfersEvent.itemsUpdated(items));
        }
      },
      onError: (Object error) {
        if (!isClosed) {
          add(StockTransfersEvent.streamError(error.toString()));
        }
      },
    );
  }

  Future<void> _stopWatching() async {
    await _cancelTransfersSubscription();
    await _cancelItemsSubscription();
  }

  Future<void> _cancelTransfersSubscription() async {
    await _transfersSubscription?.cancel();
    _transfersSubscription = null;
  }

  Future<void> _cancelItemsSubscription() async {
    await _itemsSubscription?.cancel();
    _itemsSubscription = null;
  }

  // =====================================================
  // Statistics
  // =====================================================

  Future<void> _countTransfers(
    Emitter<StockTransfersState> emit,
  ) async {
    final result = await _countAll.run();

    result.fold(
      (error) => emit(state.copyWith(
        errorMessage: error.toString(),
      )),
      (count) => emit(state.copyWith(
        totalCount: count,
      )),
    );
  }

  Future<void> _countTransfersByStatus(
    String status,
    Emitter<StockTransfersState> emit,
  ) async {
    final result = await _countByStatus.run(status);

    result.fold(
      (error) => emit(state.copyWith(
        errorMessage: error.toString(),
      )),
      (count) => emit(state.copyWith(
        statusCount: count,
        selectedStatus: status,
      )),
    );
  }

  // =====================================================
  // Dispose
  // =====================================================

  @override
  Future<void> close() async {
    await _stopWatching();
    return super.close();
  }
}
