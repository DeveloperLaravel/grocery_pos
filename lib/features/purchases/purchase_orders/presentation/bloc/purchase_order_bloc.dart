
import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/purchase_order.dart';
import '../../domain/enums/purchase_order.dart';
import '../../domain/usecases/purchase_order_crud_usecases.dart';
import '../../domain/usecases/purchase_order_query_usecases.dart';
import '../../domain/usecases/purchase_order_items_usecases.dart';
import '../../domain/usecases/purchase_order_statistics_usecases.dart';

import 'purchase_order_event.dart';
import 'purchase_order_state.dart';

@injectable
class PurchaseOrderBloc
    extends Bloc<PurchaseOrderEvent, PurchaseOrderState> {

  // CRUD
  final InsertPurchaseOrder _insertOrder;
  final UpdatePurchaseOrder _updateOrder;
  final DeletePurchaseOrder _deleteOrder;
  final GetPurchaseOrderById _getOrderById;
  final GetAllPurchaseOrders _getAllOrders;
  final WatchAllPurchaseOrders _watchAllOrders;

  // Queries
  final GetPurchaseOrdersBySupplier _getBySupplier;
  final WatchPurchaseOrdersBySupplier _watchBySupplier;
  final GetPurchaseOrdersByStatus _getByStatus;

  // Items
  final GetPurchaseOrderItems _getItems;
  final WatchPurchaseOrderItems _watchItems;
  final UpdatePurchaseOrderItem _updateItem;
  final DeletePurchaseOrderItem _deleteItem;
  final DeletePurchaseOrderItems _deleteItems;

  // Statistics
  final GetPurchaseOrderItemsCount _getItemsCount;
  final GetPurchaseOrderItemsTotal _getItemsTotal;

  StreamSubscription<List<PurchaseOrder>>? _ordersSubscription;
  StreamSubscription<List<PurchaseItem>>? _itemsSubscription;
  int _ordersWatchGeneration = 0;
  int _itemsWatchGeneration = 0;

  PurchaseOrderBloc({
    required InsertPurchaseOrder insertOrder,
    required UpdatePurchaseOrder updateOrder,
    required DeletePurchaseOrder deleteOrder,
    required GetPurchaseOrderById getOrderById,
    required GetAllPurchaseOrders getAllOrders,
    required WatchAllPurchaseOrders watchAllOrders,
    required GetPurchaseOrdersBySupplier getBySupplier,
    required WatchPurchaseOrdersBySupplier watchBySupplier,
    required GetPurchaseOrdersByStatus getByStatus,
    required GetPurchaseOrderItems getItems,
    required WatchPurchaseOrderItems watchItems,
    required UpdatePurchaseOrderItem updateItem,
    required DeletePurchaseOrderItem deleteItem,
    required DeletePurchaseOrderItems deleteItems,
    required GetPurchaseOrderItemsCount getItemsCount,
    required GetPurchaseOrderItemsTotal getItemsTotal,
  })  : _insertOrder = insertOrder,
        _updateOrder = updateOrder,
        _deleteOrder = deleteOrder,
        _getOrderById = getOrderById,
        _getAllOrders = getAllOrders,
        _watchAllOrders = watchAllOrders,
        _getBySupplier = getBySupplier,
        _watchBySupplier = watchBySupplier,
        _getByStatus = getByStatus,
        _getItems = getItems,
        _watchItems = watchItems,
        _updateItem = updateItem,
        _deleteItem = deleteItem,
        _deleteItems = deleteItems,
        _getItemsCount = getItemsCount,
        _getItemsTotal = getItemsTotal,
        super(const PurchaseOrderState()) {

    on<PurchaseOrderLoadRequested>(_onLoad);
    on<PurchaseOrderWatchRequested>(_onWatch);
    on<PurchaseOrderGetByIdRequested>(_onGetById);

    on<PurchaseOrderInsertRequested>(_onInsert);
    on<PurchaseOrderUpdateRequested>(_onUpdate);
    on<PurchaseOrderDeleteRequested>(_onDelete);

    on<PurchaseOrderGetBySupplierRequested>(_onGetBySupplier);
    on<PurchaseOrderWatchBySupplierRequested>(_onWatchBySupplier);
    on<PurchaseOrderGetByStatusRequested>(_onGetByStatus);

    on<PurchaseOrderLoadItemsRequested>(_onLoadItems);
    on<PurchaseOrderWatchItemsRequested>(_onWatchItems);
    on<PurchaseOrderUpdateItemRequested>(_onUpdateItem);
    on<PurchaseOrderDeleteItemRequested>(_onDeleteItem);
    on<PurchaseOrderDeleteItemsRequested>(_onDeleteItems);

    on<PurchaseOrderLoadItemsCountRequested>(_onLoadItemsCount);
    on<PurchaseOrderLoadItemsTotalRequested>(_onLoadItemsTotal);

    on<PurchaseOrderOrdersUpdated>((event, emit) {
      emit(state.copyWith(
        orders: event.orders,
        status: PurchaseOrderStatusView.success,
        errorMessage: null,
        successMessage: null,
      ));
    });

    on<PurchaseOrderItemsUpdated>((event, emit) {
      emit(state.copyWith(
        items: event.items,
        status: PurchaseOrderStatusView.success,
        errorMessage: null,
        successMessage: null,
      ));
    });

    on<PurchaseOrderStreamError>((event, emit) {
      emit(state.copyWith(
        status: PurchaseOrderStatusView.failure,
        errorMessage: event.message,
      ));
    });
  }

  // =====================================================
  // LOAD ALL
  // =====================================================

  Future<void> _onLoad(
    PurchaseOrderLoadRequested event,
    Emitter<PurchaseOrderState> emit,
  ) async {
    emit(state.copyWith(
      status: PurchaseOrderStatusView.loading,
      errorMessage: null,
      successMessage: null,
    ));

    final result = await _getAllOrders();

    result.fold(
      (error) => emit(state.copyWith(
        status: PurchaseOrderStatusView.failure,
        errorMessage: error,
      )),
      (orders) => emit(state.copyWith(
        status: PurchaseOrderStatusView.success,
        orders: orders,
        errorMessage: null,
      )),
    );
  }

  // =====================================================
  // WATCH ALL
  // =====================================================

  Future<void> _onWatch(
    PurchaseOrderWatchRequested event,
    Emitter<PurchaseOrderState> emit,
  ) async {
    await _cancelOrdersSubscription();

    emit(state.copyWith(
      status: PurchaseOrderStatusView.loading,
      errorMessage: null,
      successMessage: null,
    ));

    final generation = ++_ordersWatchGeneration;
    _ordersSubscription = _watchAllOrders().listen(
      (orders) {
        if (!isClosed && generation == _ordersWatchGeneration) {
          add(PurchaseOrderEvent.ordersUpdated(orders: orders));
        }
      },
      onError: (error) {
        if (!isClosed && generation == _ordersWatchGeneration) {
          add(PurchaseOrderEvent.streamError(
            message: error.toString(),
          ));
        }
      },
    );
  }

  // =====================================================
  // GET BY ID
  // =====================================================

  Future<void> _onGetById(
    PurchaseOrderGetByIdRequested event,
    Emitter<PurchaseOrderState> emit,
  ) async {
    emit(state.copyWith(
      status: PurchaseOrderStatusView.loading,
    ));

    final result = await _getOrderById(event.id);

    result.fold(
      (error) => emit(state.copyWith(
        status: PurchaseOrderStatusView.failure,
        errorMessage: error,
      )),
      (order) => emit(state.copyWith(
        status: PurchaseOrderStatusView.success,
        selectedOrder: order,
        errorMessage: null,
      )),
    );
  }

  // =====================================================
  // INSERT
  // =====================================================

  Future<void> _onInsert(
    PurchaseOrderInsertRequested event,
    Emitter<PurchaseOrderState> emit,
  ) async {
    emit(state.copyWith(
      status: PurchaseOrderStatusView.loading,
      errorMessage: null,
      successMessage: null,
    ));

    final result = await _insertOrder(event.order);

    result.fold(
      (error) => emit(state.copyWith(
        status: PurchaseOrderStatusView.failure,
        errorMessage: error,
      )),
      (id) => emit(state.copyWith(
        status: PurchaseOrderStatusView.success,
        successMessage: 'تم إنشاء أمر الشراء بنجاح.',
        errorMessage: null,
      )),
    );
  }

  // =====================================================
  // UPDATE
  // =====================================================

  Future<void> _onUpdate(
    PurchaseOrderUpdateRequested event,
    Emitter<PurchaseOrderState> emit,
  ) async {
    emit(state.copyWith(
      status: PurchaseOrderStatusView.loading,
      errorMessage: null,
      successMessage: null,
    ));

    final result = await _updateOrder(event.order);

    result.fold(
      (error) => emit(state.copyWith(
        status: PurchaseOrderStatusView.failure,
        errorMessage: error,
      )),
      (updated) => emit(state.copyWith(
        status: PurchaseOrderStatusView.success,
        successMessage: updated
            ? 'تم تعديل أمر الشراء بنجاح.'
            : 'لم يتم العثور على أمر الشراء.',
        errorMessage: null,
      )),
    );
  }

  // =====================================================
  // DELETE
  // =====================================================

  Future<void> _onDelete(
    PurchaseOrderDeleteRequested event,
    Emitter<PurchaseOrderState> emit,
  ) async {
    emit(state.copyWith(
      status: PurchaseOrderStatusView.loading,
      errorMessage: null,
      successMessage: null,
    ));

    final result = await _deleteOrder(event.id);

    result.fold(
      (error) => emit(state.copyWith(
        status: PurchaseOrderStatusView.failure,
        errorMessage: error,
      )),
      (deleted) => emit(state.copyWith(
        status: PurchaseOrderStatusView.success,
        successMessage: deleted
            ? 'تم حذف أمر الشراء بنجاح.'
            : 'لم يتم العثور على أمر الشراء.',
        errorMessage: null,
        selectedOrder: state.selectedOrder?.id == event.id
            ? null
            : state.selectedOrder,
      )),
    );
  }

  // =====================================================
  // BY SUPPLIER
  // =====================================================

  Future<void> _onGetBySupplier(
    PurchaseOrderGetBySupplierRequested event,
    Emitter<PurchaseOrderState> emit,
  ) async {
    emit(state.copyWith(
      status: PurchaseOrderStatusView.loading,
    ));

    final result = await _getBySupplier(event.supplierId);

    result.fold(
      (error) => emit(state.copyWith(
        status: PurchaseOrderStatusView.failure,
        errorMessage: error,
      )),
      (orders) => emit(state.copyWith(
        status: PurchaseOrderStatusView.success,
        orders: orders,
        errorMessage: null,
      )),
    );
  }

  // =====================================================
  // WATCH BY SUPPLIER
  // =====================================================

  Future<void> _onWatchBySupplier(
    PurchaseOrderWatchBySupplierRequested event,
    Emitter<PurchaseOrderState> emit,
  ) async {
    await _cancelOrdersSubscription();

    emit(state.copyWith(
      status: PurchaseOrderStatusView.loading,
      errorMessage: null,
      successMessage: null,
    ));

    final generation = ++_ordersWatchGeneration;
    _ordersSubscription = _watchBySupplier(event.supplierId).listen(
      (orders) {
        if (!isClosed && generation == _ordersWatchGeneration) {
          add(PurchaseOrderEvent.ordersUpdated(orders: orders));
        }
      },
      onError: (error) {
        if (!isClosed && generation == _ordersWatchGeneration) {
          add(PurchaseOrderEvent.streamError(
            message: error.toString(),
          ));
        }
      },
    );
  }

  // =====================================================
  // BY STATUS
  // =====================================================

  Future<void> _onGetByStatus(
    PurchaseOrderGetByStatusRequested event,
    Emitter<PurchaseOrderState> emit,
  ) async {
    emit(state.copyWith(
      status: PurchaseOrderStatusView.loading,
    ));

    final result = await _getByStatus(event.status);

    result.fold(
      (error) => emit(state.copyWith(
        status: PurchaseOrderStatusView.failure,
        errorMessage: error,
      )),
      (orders) => emit(state.copyWith(
        status: PurchaseOrderStatusView.success,
        orders: orders,
        errorMessage: null,
      )),
    );
  }

  // =====================================================
  // LOAD ITEMS
  // =====================================================

  Future<void> _onLoadItems(
    PurchaseOrderLoadItemsRequested event,
    Emitter<PurchaseOrderState> emit,
  ) async {
    emit(state.copyWith(
      status: PurchaseOrderStatusView.loading,
    ));

    final result = await _getItems(event.orderId);

    result.fold(
      (error) => emit(state.copyWith(
        status: PurchaseOrderStatusView.failure,
        errorMessage: error,
      )),
      (items) => emit(state.copyWith(
        status: PurchaseOrderStatusView.success,
        items: items,
        errorMessage: null,
      )),
    );
  }

  // =====================================================
  // WATCH ITEMS
  // =====================================================

  Future<void> _onWatchItems(
    PurchaseOrderWatchItemsRequested event,
    Emitter<PurchaseOrderState> emit,
  ) async {
    await _cancelItemsSubscription();

    emit(state.copyWith(
      status: PurchaseOrderStatusView.loading,
      errorMessage: null,
      successMessage: null,
    ));

    final generation = ++_itemsWatchGeneration;
    _itemsSubscription = _watchItems(event.orderId).listen(
      (items) {
        if (!isClosed && generation == _itemsWatchGeneration) {
          add(PurchaseOrderEvent.itemsUpdated(items: items));
        }
      },
      onError: (error) {
        if (!isClosed && generation == _itemsWatchGeneration) {
          add(PurchaseOrderEvent.streamError(
            message: error.toString(),
          ));
        }
      },
    );
  }

  // =====================================================
  // UPDATE ITEM
  // =====================================================

  Future<void> _onUpdateItem(
    PurchaseOrderUpdateItemRequested event,
    Emitter<PurchaseOrderState> emit,
  ) async {
    emit(state.copyWith(
      status: PurchaseOrderStatusView.loading,
    ));

    final result = await _updateItem(
      id: event.id,
      item: event.item,
    );

    result.fold(
      (error) => emit(state.copyWith(
        status: PurchaseOrderStatusView.failure,
        errorMessage: error,
      )),
      (updated) => emit(state.copyWith(
        status: PurchaseOrderStatusView.success,
        successMessage: updated
            ? 'تم تعديل الصنف بنجاح.'
            : 'لم يتم العثور على الصنف.',
      )),
    );
  }

  // =====================================================
  // DELETE ITEM
  // =====================================================

  Future<void> _onDeleteItem(
    PurchaseOrderDeleteItemRequested event,
    Emitter<PurchaseOrderState> emit,
  ) async {
    emit(state.copyWith(
      status: PurchaseOrderStatusView.loading,
    ));

    final result = await _deleteItem(event.id);

    result.fold(
      (error) => emit(state.copyWith(
        status: PurchaseOrderStatusView.failure,
        errorMessage: error,
      )),
      (deleted) => emit(state.copyWith(
        status: PurchaseOrderStatusView.success,
        successMessage: deleted
            ? 'تم حذف الصنف بنجاح.'
            : 'لم يتم العثور على الصنف.',
      )),
    );
  }

  // =====================================================
  // DELETE ALL ITEMS
  // =====================================================

  Future<void> _onDeleteItems(
    PurchaseOrderDeleteItemsRequested event,
    Emitter<PurchaseOrderState> emit,
  ) async {
    emit(state.copyWith(
      status: PurchaseOrderStatusView.loading,
    ));

    final result = await _deleteItems(event.orderId);

    result.fold(
      (error) => emit(state.copyWith(
        status: PurchaseOrderStatusView.failure,
        errorMessage: error,
      )),
      (count) => emit(state.copyWith(
        status: PurchaseOrderStatusView.success,
        successMessage: 'تم حذف $count صنف بنجاح.',
        items: const [],
        itemsCount: 0,
        itemsTotal: 0,
      )),
    );
  }

  // =====================================================
  // ITEMS COUNT
  // =====================================================

  Future<void> _onLoadItemsCount(
    PurchaseOrderLoadItemsCountRequested event,
    Emitter<PurchaseOrderState> emit,
  ) async {
    final result = await _getItemsCount(event.orderId);

    result.fold(
      (error) => emit(state.copyWith(
        errorMessage: error,
        status: PurchaseOrderStatusView.failure,
      )),
      (count) => emit(state.copyWith(
        itemsCount: count,
        errorMessage: null,
      )),
    );
  }

  // =====================================================
  // ITEMS TOTAL
  // =====================================================

  Future<void> _onLoadItemsTotal(
    PurchaseOrderLoadItemsTotalRequested event,
    Emitter<PurchaseOrderState> emit,
  ) async {
    final result = await _getItemsTotal(event.orderId);

    result.fold(
      (error) => emit(state.copyWith(
        errorMessage: error,
        status: PurchaseOrderStatusView.failure,
      )),
      (total) => emit(state.copyWith(
        itemsTotal: total,
        errorMessage: null,
      )),
    );
  }

  // =====================================================
  // CLOSE
  // =====================================================

  @override
  Future<void> close() async {
    _ordersWatchGeneration++;
    _itemsWatchGeneration++;
    await _cancelOrdersSubscription();
    await _cancelItemsSubscription();
    return super.close();
  }

  Future<void> _cancelOrdersSubscription() async {
    final subscription = _ordersSubscription;
    _ordersSubscription = null;
    await subscription?.cancel();
  }

  Future<void> _cancelItemsSubscription() async {
    final subscription = _itemsSubscription;
    _itemsSubscription = null;
    await subscription?.cancel();
  }
}
