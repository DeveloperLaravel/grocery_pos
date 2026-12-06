import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/price_list_item.dart';
import '../../domain/usecases/price_list_items.dart';
import 'price_list_items_event.dart';
import 'price_list_items_state.dart';

@lazySingleton
class PriceListItemsBloc
    extends Bloc<PriceListItemsEvent, PriceListItemsState> {
  // =====================================================
  // USECASES
  // =====================================================

  final GetPriceListItems _getAll;
  final WatchPriceListItems _watchAll;
  final GetPriceListItemsByList _getByPriceList;
  final WatchPriceListItemsByList _watchItemsByPriceList;
  final GetPriceListItemsByProduct _getByProduct;
  final GetPriceListItemById _getById;
  final GetApplicablePrice _getApplicablePrice;
  final CheckPriceListItemExists _checkExists;
  final CreatePriceListItem _create;
  final UpdatePriceListItem _update;
  final SetPriceListItemActive _setActive;
  final DeletePriceListItem _delete;
  final DeletePriceListItemsByList _deleteByPriceList;

  // =====================================================
  // STREAM
  // =====================================================

  StreamSubscription<List<PriceListItem>>? _subscription;

  // =====================================================
  // CONSTRUCTOR
  // =====================================================

  PriceListItemsBloc({
    required GetPriceListItems getAll,
    required WatchPriceListItems watchAll,
    required GetPriceListItemsByList getByPriceList,
    required WatchPriceListItemsByList watchByPriceList,
    required GetPriceListItemsByProduct getByProduct,
    required GetPriceListItemById getById,
    required GetApplicablePrice getApplicablePrice,
    required CheckPriceListItemExists checkExists,
    required CreatePriceListItem create,
    required UpdatePriceListItem update,
    required SetPriceListItemActive setActive,
    required DeletePriceListItem delete,
    required DeletePriceListItemsByList deleteByPriceList,
  })  : _getAll = getAll,
        _watchAll = watchAll,
        _getByPriceList = getByPriceList,
        _watchItemsByPriceList = watchByPriceList,
        _getByProduct = getByProduct,
        _getById = getById,
        _getApplicablePrice = getApplicablePrice,
        _checkExists = checkExists,
        _create = create,
        _update = update,
        _setActive = setActive,
        _delete = delete,
        _deleteByPriceList = deleteByPriceList,
        super(const PriceListItemsState()) {
    on<PriceListItemsEvent>(_onEvent);
  }

  // =====================================================
  // EVENT HANDLER
  // =====================================================

  Future<void> _onEvent(
    PriceListItemsEvent event,
    Emitter<PriceListItemsState> emit,
  ) async {
    await event.map<Future<void>>(
      streamUpdated: (e) async {
        emit(state.copyWith(
          status: PriceListItemsStatus.loaded,
          items: e.items,
          errorMessage: null,
        ));
      },
      load: (_) => _load(emit),
      watch: (_) => _watchAllItems(emit),
      getByPriceList: (e) => _loadByPriceList(e.priceListId, emit),
      watchByPriceList: (e) => _watchByPriceList(e.priceListId, emit),
      getByProduct: (e) => _getItemsByProduct(e.productId, emit),
      getById: (e) => _getItemById(e.id, emit),
      getApplicablePrice: (e) => _getApplicable(
        priceListId: e.priceListId,
        productId: e.productId,
        quantity: e.quantity,
        productUnitId: e.productUnitId,
        emit: emit,
      ),
      checkExists: (e) => _checkItemExists(
        priceListId: e.priceListId,
        productId: e.productId,
        productUnitId: e.productUnitId,
        emit: emit,
      ),
      create: (e) => _createItem(e.item, emit),
      update: (e) => _updateItem(e.id, e.item, emit),
      setActive: (e) => _changeActive(e.id, e.active, emit),
      delete: (e) => _deleteItem(e.id, emit),
      deleteByPriceList: (e) => _deleteItemsByPriceList(
        e.priceListId,
        emit,
      ),
      clearMessages: (_) async => _clearMessages(emit),
    );
  }

  // =====================================================
  // LOAD ALL
  // =====================================================

  Future<void> _load(
    Emitter<PriceListItemsState> emit,
  ) async {
    emit(state.copyWith(
      status: PriceListItemsStatus.loading,
      errorMessage: null,
    ));

    final result = await _getAll().run();

    if (isClosed) return;

    result.fold(
      (error) => emit(state.copyWith(
        status: PriceListItemsStatus.failure,
        errorMessage: error,
      )),
      (items) => emit(state.copyWith(
        status: PriceListItemsStatus.loaded,
        items: items,
        errorMessage: null,
      )),
    );
  }

  // =====================================================
  // WATCH ALL
  // =====================================================

  Future<void> _watchAllItems(
    Emitter<PriceListItemsState> emit,
  ) async {
    await _subscription?.cancel();

    if (isClosed) return;

    _subscription = _watchAll().listen(
      (items) {
        if (!isClosed) {
          add(PriceListItemsEvent.streamUpdated(items: items));
        }
      },
      onError: (Object error) {
        if (!isClosed) add(const PriceListItemsEvent.clearMessages());
      },
    );
  }

  // =====================================================
  // GET BY PRICE LIST
  // =====================================================

  Future<void> _loadByPriceList(
    int priceListId,
    Emitter<PriceListItemsState> emit,
  ) async {
    emit(state.copyWith(
      status: PriceListItemsStatus.loading,
      errorMessage: null,
    ));

    final result = await _getByPriceList(priceListId).run();

    if (isClosed) return;

    result.fold(
      (error) => emit(state.copyWith(
        status: PriceListItemsStatus.failure,
        errorMessage: error,
      )),
      (items) => emit(state.copyWith(
        status: PriceListItemsStatus.loaded,
        items: items,
        errorMessage: null,
      )),
    );
  }

  // =====================================================
  // WATCH BY PRICE LIST
  // =====================================================

  Future<void> _watchByPriceList(
    int priceListId,
    Emitter<PriceListItemsState> emit,
  ) async {
    await _subscription?.cancel();

    if (isClosed) return;

    _subscription = _watchItemsByPriceList(priceListId).listen(
      (items) {
        if (!isClosed) {
          add(PriceListItemsEvent.streamUpdated(items: items));
        }
      },
      onError: (Object error) {
        if (!isClosed) {
          add(const PriceListItemsEvent.clearMessages());
        }
      },
    );
  }

  // =====================================================
  // GET BY PRODUCT
  // =====================================================

  Future<void> _getItemsByProduct(
    int productId,
    Emitter<PriceListItemsState> emit,
  ) async {
    emit(state.copyWith(
      status: PriceListItemsStatus.loading,
      errorMessage: null,
    ));

    final result = await _getByProduct(productId).run();

    if (isClosed) return;

    result.fold(
      (error) => emit(state.copyWith(
        status: PriceListItemsStatus.failure,
        errorMessage: error,
      )),
      (items) => emit(state.copyWith(
        status: PriceListItemsStatus.loaded,
        items: items,
        errorMessage: null,
      )),
    );
  }

  // =====================================================
  // GET BY ID
  // =====================================================

  Future<void> _getItemById(
    int id,
    Emitter<PriceListItemsState> emit,
  ) async {
    final result = await _getById(id).run();

    if (isClosed) return;

    result.fold(
      (error) => emit(state.copyWith(errorMessage: error)),
      (item) => emit(state.copyWith(
        selectedItem: item,
        errorMessage: null,
      )),
    );
  }

  // =====================================================
  // GET APPLICABLE PRICE
  // =====================================================

  Future<void> _getApplicable({
    required int priceListId,
    required int productId,
    required double quantity,
    int? productUnitId,
    required Emitter<PriceListItemsState> emit,
  }) async {
    if (quantity <= 0) {
      emit(state.copyWith(
        applicablePrice: null,
        errorMessage: 'يجب أن تكون الكمية أكبر من صفر',
      ));
      return;
    }

    emit(state.copyWith(
      errorMessage: null,
      applicablePrice: null,
    ));

    final result = await _getApplicablePrice(
      priceListId: priceListId,
      productId: productId,
      quantity: quantity,
      productUnitId: productUnitId,
    ).run();

    if (isClosed) return;

    result.fold(
      (error) => emit(state.copyWith(errorMessage: error)),
      (item) => emit(state.copyWith(
        applicablePrice: item,
        errorMessage: null,
      )),
    );
  }

  // =====================================================
  // CHECK EXISTS
  // =====================================================

  Future<void> _checkItemExists({
    required int priceListId,
    required int productId,
    int? productUnitId,
    required Emitter<PriceListItemsState> emit,
  }) async {
    emit(state.copyWith(
      isChecking: true,
      exists: null,
      errorMessage: null,
    ));

    final result = await _checkExists(
      priceListId: priceListId,
      productId: productId,
      productUnitId: productUnitId,
    ).run();

    if (isClosed) return;

    result.fold(
      (error) => emit(state.copyWith(
        isChecking: false,
        errorMessage: error,
      )),
      (exists) => emit(state.copyWith(
        isChecking: false,
        exists: exists,
        errorMessage: null,
      )),
    );
  }

  // =====================================================
  // CREATE
  // =====================================================

  Future<void> _createItem(
    PriceListItem item,
    Emitter<PriceListItemsState> emit,
  ) async {
    emit(state.copyWith(
      isSubmitting: true,
      errorMessage: null,
      successMessage: null,
    ));

    final result = await _create(item).run();

    if (isClosed) return;

    result.fold(
      (error) => emit(state.copyWith(
        isSubmitting: false,
        errorMessage: error,
      )),
      (id) {
        emit(state.copyWith(
          isSubmitting: false,
          successMessage: 'تمت إضافة سعر المنتج بنجاح',
        ));

        add(PriceListItemsEvent.getByPriceList(
          priceListId: item.priceListId,
        ));
      },
    );
  }

  // =====================================================
  // UPDATE
  // =====================================================

  Future<void> _updateItem(
    int id,
    PriceListItem item,
    Emitter<PriceListItemsState> emit,
  ) async {
    emit(state.copyWith(
      isSubmitting: true,
      errorMessage: null,
      successMessage: null,
    ));

    final result = await _update(
      id: id,
      item: item,
    ).run();

    if (isClosed) return;

    result.fold(
      (error) => emit(state.copyWith(
        isSubmitting: false,
        errorMessage: error,
      )),
      (updated) {
        emit(state.copyWith(
          isSubmitting: false,
          successMessage: updated
              ? 'تم تحديث سعر المنتج بنجاح'
              : 'لم يتم العثور على سعر المنتج',
        ));

        if (updated) {
          add(PriceListItemsEvent.getByPriceList(
            priceListId: item.priceListId,
          ));
        }
      },
    );
  }

  // =====================================================
  // SET ACTIVE
  // =====================================================

  Future<void> _changeActive(
    int id,
    bool active,
    Emitter<PriceListItemsState> emit,
  ) async {
    final result = await _setActive(
      id: id,
      active: active,
    ).run();

    if (isClosed) return;

    result.fold(
      (error) => emit(state.copyWith(errorMessage: error)),
      (success) {
        emit(state.copyWith(
          successMessage: success
              ? (active ? 'تم تفعيل سعر المنتج' : 'تم إيقاف سعر المنتج')
              : 'لم يتم العثور على سعر المنتج',
        ));

        if (success && state.selectedItem != null) {
          add(PriceListItemsEvent.getByPriceList(
            priceListId: state.selectedItem!.priceListId,
          ));
        } else if (success) {
          add(const PriceListItemsEvent.load());
        }
      },
    );
  }

  // =====================================================
  // DELETE
  // =====================================================

  Future<void> _deleteItem(
    int id,
    Emitter<PriceListItemsState> emit,
  ) async {
    emit(state.copyWith(
      isSubmitting: true,
      errorMessage: null,
      successMessage: null,
    ));

    final result = await _delete(id).run();

    if (isClosed) return;

    result.fold(
      (error) => emit(state.copyWith(
        isSubmitting: false,
        errorMessage: error,
      )),
      (deleted) {
        emit(state.copyWith(
          isSubmitting: false,
          selectedItem:
              state.selectedItem?.id == id ? null : state.selectedItem,
          successMessage:
              deleted ? 'تم حذف سعر المنتج بنجاح' : 'سعر المنتج غير موجود',
        ));

        if (deleted) add(const PriceListItemsEvent.load());
      },
    );
  }

  // =====================================================
  // DELETE BY PRICE LIST
  // =====================================================

  Future<void> _deleteItemsByPriceList(
    int priceListId,
    Emitter<PriceListItemsState> emit,
  ) async {
    emit(state.copyWith(
      isSubmitting: true,
      errorMessage: null,
      successMessage: null,
    ));

    final result = await _deleteByPriceList(priceListId).run();

    if (isClosed) return;

    result.fold(
      (error) => emit(state.copyWith(
        isSubmitting: false,
        errorMessage: error,
      )),
      (count) {
        emit(state.copyWith(
          isSubmitting: false,
          items: state.items
              .where((item) => item.priceListId != priceListId)
              .toList(),
          successMessage: 'تم حذف $count من أسعار المنتجات',
        ));
      },
    );
  }

  // =====================================================
  // CLEAR MESSAGES
  // =====================================================

  void _clearMessages(
    Emitter<PriceListItemsState> emit,
  ) {
    emit(state.copyWith(
      errorMessage: null,
      successMessage: null,
    ));
  }

  // =====================================================
  // CLOSE
  // =====================================================

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
