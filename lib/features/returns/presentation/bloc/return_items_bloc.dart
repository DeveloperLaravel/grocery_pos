import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/usecases/return_items_crud_usecases.dart';
import '../../domain/usecases/return_items_query_usecases.dart';
import 'return_items_event.dart';
import 'return_items_state.dart';

@injectable
class ReturnItemsBloc extends Bloc<ReturnItemsEvent, ReturnItemsState> {
  // =====================================================
  // CRUD USECASES
  // =====================================================

  final AddReturnItem _addReturnItem;
  final UpdateReturnItem _updateReturnItem;
  final DeleteReturnItem _deleteReturnItem;
  final DeleteReturnItems _deleteReturnItems;

  // =====================================================
  // QUERY USECASES
  // =====================================================

  final GetAllReturnItems _getAllReturnItems;
  final GetReturnItemById _getReturnItemById;
  final GetReturnItemsByReturnId _getReturnItemsByReturnId;
  final WatchReturnItems _watchReturnItems;
  final GetReturnItemsByProductId _getReturnItemsByProductId;
  final GetReturnItemsBySaleItemId _getReturnItemsBySaleItemId;

  final GetPreviouslyReturnedQuantity _getPreviouslyReturnedQuantity;
  final GetAvailableReturnQuantity _getAvailableReturnQuantity;

  final GetReturnItemsCount _getReturnItemsCount;
  final GetReturnTotalQuantity _getReturnTotalQuantity;
  final GetReturnTotalBaseQuantity _getReturnTotalBaseQuantity;
  final GetReturnItemsTotalAmount _getReturnItemsTotalAmount;

  // =====================================================
  // SUBSCRIPTION
  // =====================================================

  StreamSubscription? _itemsSubscription;

  ReturnItemsBloc(
    this._addReturnItem,
    this._updateReturnItem,
    this._deleteReturnItem,
    this._deleteReturnItems,
    this._getAllReturnItems,
    this._getReturnItemById,
    this._getReturnItemsByReturnId,
    this._watchReturnItems,
    this._getReturnItemsByProductId,
    this._getReturnItemsBySaleItemId,
    this._getPreviouslyReturnedQuantity,
    this._getAvailableReturnQuantity,
    this._getReturnItemsCount,
    this._getReturnTotalQuantity,
    this._getReturnTotalBaseQuantity,
    this._getReturnItemsTotalAmount,
  ) : super(const ReturnItemsState()) {
    on<LoadAllReturnItems>(_onLoadAll);
    on<LoadReturnItemById>(_onLoadById);
    on<LoadReturnItemsByReturnId>(_onLoadByReturnId);
    on<WatchReturnItemsByReturnId>(_onWatchByReturnId);
    on<LoadReturnItemsByProductId>(_onLoadByProductId);
    on<LoadReturnItemsBySaleItemId>(_onLoadBySaleItemId);

    on<AddReturnItemEvent>(_onAdd);
    on<UpdateReturnItemEvent>(_onUpdate);
    on<DeleteReturnItemEvent>(_onDelete);
    on<DeleteAllReturnItemsEvent>(_onDeleteAll);

    on<LoadPreviouslyReturnedQuantity>(_onLoadPreviouslyReturned);
    on<LoadAvailableReturnQuantity>(_onLoadAvailableQuantity);

    on<LoadReturnItemsStatistics>(_onLoadStatistics);

    on<ReturnItemsStreamUpdated>(_onStreamUpdated);
    on<ReturnItemsStreamFailed>(_onStreamFailed);

    on<ClearReturnItemsMessage>(
      (event, emit) => emit(state.copyWith(
        errorMessage: null,
        successMessage: null,
      )),
    );
  }

  // =====================================================
  // HELPERS
  // =====================================================

  void _error(
    Emitter<ReturnItemsState> emit,
    String message,
  ) {
    emit(state.copyWith(
      isLoading: false,
      isSaving: false,
      isDeleting: false,
      isProcessing: false,
      errorMessage: message,
      successMessage: null,
    ));
  }

  Future<void> _refreshStatistics(
    int returnId,
    Emitter<ReturnItemsState> emit,
  ) async {
    final count = await _getReturnItemsCount(returnId).run();
    if (isClosed) return;

    final quantity = await _getReturnTotalQuantity(returnId).run();
    if (isClosed) return;

    final baseQuantity = await _getReturnTotalBaseQuantity(returnId).run();
    if (isClosed) return;

    final amount = await _getReturnItemsTotalAmount(returnId).run();
    if (isClosed) return;

    emit(state.copyWith(
      itemsCount: count.fold(
        (_) => state.itemsCount,
        (value) => value,
      ),
      totalQuantity: quantity.fold(
        (_) => state.totalQuantity,
        (value) => value,
      ),
      totalBaseQuantity: baseQuantity.fold(
        (_) => state.totalBaseQuantity,
        (value) => value,
      ),
      totalAmount: amount.fold(
        (_) => state.totalAmount,
        (value) => value,
      ),
    ));
  }

  // =====================================================
  // LOAD ALL
  // =====================================================

  Future<void> _onLoadAll(
    LoadAllReturnItems event,
    Emitter<ReturnItemsState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
    ));

    final result = await _getAllReturnItems().run();

    result.match(
      (error) => _error(emit, error),
      (items) => emit(state.copyWith(
        items: items,
        isLoading: false,
        errorMessage: null,
      )),
    );
  }

  // =====================================================
  // LOAD BY ID
  // =====================================================

  Future<void> _onLoadById(
    LoadReturnItemById event,
    Emitter<ReturnItemsState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));

    final result = await _getReturnItemById(event.id).run();

    result.match(
      (error) => _error(emit, error),
      (item) => emit(state.copyWith(
        selectedItem: item,
        isLoading: false,
        errorMessage: item == null ? 'الصنف غير موجود' : null,
      )),
    );
  }

  // =====================================================
  // LOAD BY RETURN ID
  // =====================================================

  Future<void> _onLoadByReturnId(
    LoadReturnItemsByReturnId event,
    Emitter<ReturnItemsState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));

    final result = await _getReturnItemsByReturnId(
      event.returnId,
    ).run();

    result.match(
      (error) => _error(emit, error),
      (items) {
        emit(state.copyWith(
          items: items,
          isLoading: false,
          errorMessage: null,
        ));
      },
    );

    await _refreshStatistics(event.returnId, emit);
  }

  // =====================================================
  // WATCH BY RETURN ID
  // =====================================================

  Future<void> _onWatchByReturnId(
    WatchReturnItemsByReturnId event,
    Emitter<ReturnItemsState> emit,
  ) async {
    await _itemsSubscription?.cancel();

    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
    ));

    _itemsSubscription = _watchReturnItems(event.returnId).listen(
      (result) {
        if (isClosed) return;

        result.match(
          (error) => add(
            ReturnItemsEvent.streamFailed(message: error),
          ),
          (items) => add(
            ReturnItemsEvent.streamUpdated(items: items),
          ),
        );
      },
      onError: (Object error) {
        if (!isClosed) {
          add(ReturnItemsEvent.streamFailed(
            message: error.toString(),
          ));
        }
      },
    );
  }

  Future<void> _onStreamUpdated(
    ReturnItemsStreamUpdated event,
    Emitter<ReturnItemsState> emit,
  ) async {
    emit(state.copyWith(
      items: event.items,
      isLoading: false,
      errorMessage: null,
    ));
  }

  void _onStreamFailed(
    ReturnItemsStreamFailed event,
    Emitter<ReturnItemsState> emit,
  ) {
    _error(emit, event.message);
  }

  // =====================================================
  // LOAD BY PRODUCT
  // =====================================================

  Future<void> _onLoadByProductId(
    LoadReturnItemsByProductId event,
    Emitter<ReturnItemsState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));

    final result = await _getReturnItemsByProductId(
      event.productId,
    ).run();

    result.match(
      (error) => _error(emit, error),
      (items) => emit(state.copyWith(
        items: items,
        isLoading: false,
        errorMessage: null,
      )),
    );
  }

  // =====================================================
  // LOAD BY SALE ITEM
  // =====================================================

  Future<void> _onLoadBySaleItemId(
    LoadReturnItemsBySaleItemId event,
    Emitter<ReturnItemsState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));

    final result = await _getReturnItemsBySaleItemId(
      event.saleItemId,
    ).run();

    result.match(
      (error) => _error(emit, error),
      (items) => emit(state.copyWith(
        items: items,
        isLoading: false,
        errorMessage: null,
      )),
    );
  }

  // =====================================================
  // ADD ITEM
  // =====================================================

  Future<void> _onAdd(
    AddReturnItemEvent event,
    Emitter<ReturnItemsState> emit,
  ) async {
    emit(state.copyWith(
      isSaving: true,
      errorMessage: null,
      successMessage: null,
    ));

    final result = await _addReturnItem(
      returnId: event.returnId,
      saleItemId: event.saleItemId,
      productId: event.productId,
      productUnitId: event.productUnitId,
      productName: event.productName,
      unitName: event.unitName,
      quantity: event.quantity,
      conversionFactor: event.conversionFactor,
      baseQuantity: event.baseQuantity,
      baseUnit: event.baseUnit,
      unitPrice: event.unitPrice,
      originalQuantity: event.originalQuantity,
      originalBaseQuantity: event.originalBaseQuantity,
      discountPercentage: event.discountPercentage,
      discountAmount: event.discountAmount,
      taxPercentage: event.taxPercentage,
      taxAmount: event.taxAmount,
      subtotal: event.subtotal,
      totalAmount: event.totalAmount,
      itemCondition: event.itemCondition,
      inventoryDisposition: event.inventoryDisposition,
      addedToStock: event.addedToStock,
      reason: event.reason,
      notes: event.notes,
    ).run();

    await result.match(
      (error) async => _error(emit, error),
      (id) async {
        final fetched = await _getReturnItemsByReturnId(
          event.returnId,
        ).run();

        emit(state.copyWith(
          items: fetched.fold(
            (_) => state.items,
            (items) => items,
          ),
          isSaving: false,
          successMessage: 'تمت إضافة الصنف إلى المرتجع',
          errorMessage: null,
        ));

        await _refreshStatistics(event.returnId, emit);
      },
    );
  }

  // =====================================================
  // UPDATE ITEM
  // =====================================================

  Future<void> _onUpdate(
    UpdateReturnItemEvent event,
    Emitter<ReturnItemsState> emit,
  ) async {
    emit(state.copyWith(
      isSaving: true,
      errorMessage: null,
    ));

    final result = await _updateReturnItem(
      itemId: event.itemId,
      quantity: event.quantity,
      conversionFactor: event.conversionFactor,
      baseQuantity: event.baseQuantity,
      unitPrice: event.unitPrice,
      discountPercentage: event.discountPercentage,
      discountAmount: event.discountAmount,
      taxPercentage: event.taxPercentage,
      taxAmount: event.taxAmount,
      subtotal: event.subtotal,
      totalAmount: event.totalAmount,
      itemCondition: event.itemCondition,
      inventoryDisposition: event.inventoryDisposition,
      reason: event.reason,
      notes: event.notes,
    ).run();

    await result.match(
      (error) async => _error(emit, error),
      (updated) async {
        if (!updated) {
          _error(emit, 'تعذر تعديل الصنف');
          return;
        }

        final fetched = await _getReturnItemById(event.itemId).run();

        final item = fetched.fold(
          (_) => null,
          (value) => value,
        );

        emit(state.copyWith(
          items: item == null
              ? state.items
              : state.items
                  .map(
                    (e) => e.id == item.id ? item : e,
                  )
                  .toList(),
          selectedItem: item ?? state.selectedItem,
          isSaving: false,
          successMessage: 'تم تعديل الصنف بنجاح',
          errorMessage: null,
        ));

        final parentId = item?.returnId;
        if (parentId != null) {
          await _refreshStatistics(parentId, emit);
        }
      },
    );
  }

  // =====================================================
  // DELETE ITEM
  // =====================================================

  Future<void> _onDelete(
    DeleteReturnItemEvent event,
    Emitter<ReturnItemsState> emit,
  ) async {
    emit(state.copyWith(
      isDeleting: true,
      errorMessage: null,
    ));

    final result = await _deleteReturnItem(event.itemId).run();

    await result.match(
      (error) async => _error(emit, error),
      (deleted) async {
        if (!deleted) {
          _error(emit, 'لم يتم العثور على الصنف');
          return;
        }

        final item = state.items
            .where(
              (e) => e.id == event.itemId,
            )
            .firstOrNull;

        emit(state.copyWith(
          items: state.items
              .where(
                (e) => e.id != event.itemId,
              )
              .toList(),
          selectedItem: state.selectedItem?.id == event.itemId
              ? null
              : state.selectedItem,
          isDeleting: false,
          successMessage: 'تم حذف الصنف بنجاح',
          errorMessage: null,
        ));

        if (item != null) {
          await _refreshStatistics(item.returnId, emit);
        }
      },
    );
  }

  // =====================================================
  // DELETE ALL
  // =====================================================

  Future<void> _onDeleteAll(
    DeleteAllReturnItemsEvent event,
    Emitter<ReturnItemsState> emit,
  ) async {
    emit(state.copyWith(
      isDeleting: true,
      errorMessage: null,
    ));

    final result = await _deleteReturnItems(event.returnId).run();

    await result.match(
      (error) async => _error(emit, error),
      (_) async {
        emit(state.copyWith(
          items: [],
          selectedItem: null,
          isDeleting: false,
          successMessage: 'تم حذف جميع أصناف المرتجع',
          errorMessage: null,
        ));

        await _refreshStatistics(event.returnId, emit);
      },
    );
  }

  // =====================================================
  // PREVIOUSLY RETURNED QUANTITY
  // =====================================================

  Future<void> _onLoadPreviouslyReturned(
    LoadPreviouslyReturnedQuantity event,
    Emitter<ReturnItemsState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
    ));

    final result = await _getPreviouslyReturnedQuantity(
      saleItemId: event.saleItemId,
      saleId: event.saleId,
    ).run();

    result.match(
      (error) => _error(emit, error),
      (quantity) => emit(state.copyWith(
        previouslyReturnedQuantity: quantity,
        isLoading: false,
        errorMessage: null,
      )),
    );
  }

  // =====================================================
  // AVAILABLE QUANTITY
  // =====================================================

  Future<void> _onLoadAvailableQuantity(
    LoadAvailableReturnQuantity event,
    Emitter<ReturnItemsState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
    ));

    final result = await _getAvailableReturnQuantity(
      saleItemId: event.saleItemId,
      saleId: event.saleId,
      originalQuantity: event.originalQuantity,
    ).run();

    result.match(
      (error) => _error(emit, error),
      (quantity) => emit(state.copyWith(
        availableQuantity: quantity,
        isLoading: false,
        errorMessage: null,
      )),
    );
  }

  // =====================================================
  // STATISTICS
  // =====================================================

  Future<void> _onLoadStatistics(
    LoadReturnItemsStatistics event,
    Emitter<ReturnItemsState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
    ));

    await _refreshStatistics(event.returnId, emit);

    if (!isClosed) {
      emit(state.copyWith(isLoading: false));
    }
  }

  // =====================================================
  // CLOSE
  // =====================================================

  @override
  Future<void> close() async {
    await _itemsSubscription?.cancel();
    return super.close();
  }
}
