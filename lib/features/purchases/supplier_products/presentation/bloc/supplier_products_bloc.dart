import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/supplier_product.dart';
import '../../domain/usecases/supplier_product_crud_usecases.dart';
import '../../domain/usecases/supplier_product_history_usecases.dart.dart';
import '../../domain/usecases/supplier_product_query_usecases.dart';

import 'supplier_products_event.dart';
import 'supplier_products_state.dart';

@injectable
class SupplierProductsBloc
    extends Bloc<SupplierProductsEvent, SupplierProductsState> {
  final SupplierProductCrudUseCases _crudUseCases;
  final SupplierProductQueryUseCases _queryUseCases;
  final SupplierProductHistoryUseCases _historyUseCases;

  StreamSubscription<List<SupplierProduct>>? _subscription;
  int _requestId = 0;
  int _nextSubscriptionId = 0;
  int? _activeSubscriptionId;
  int? _activeSupplierId;

  SupplierProductsBloc(
    this._crudUseCases,
    this._queryUseCases,
    this._historyUseCases,
  ) : super(const SupplierProductsState()) {
    on<SupplierProductsEvent>(_onEvent);
  }

  // ============================================================
  // Dispatcher
  // ============================================================

  Future<void> _onEvent(
    SupplierProductsEvent event,
    Emitter<SupplierProductsState> emit,
  ) async {
    await event.map<Future<void>>(
      loadBySupplier: (e) => _loadBySupplier(e.supplierId, emit),
      loadByProduct: (e) => _loadByProduct(e.productId, emit),
      loadPreferredSuppliers: (e) => _loadPreferredSuppliers(e.productId, emit),
      loadActiveProducts: (_) => _loadActiveProducts(emit),
      getById: (e) => _getById(e.id, emit),
      searchByCode: (e) => _searchByCode(e.code, emit),
      watchBySupplier: (e) => _watchBySupplier(e.supplierId, emit),
      stopWatching: (_) => _stopWatching(emit),
      streamUpdated: (e) => _onStreamUpdated(
        e.subscriptionId,
        e.products,
        emit,
      ),
      streamFailed: (e) => _onStreamFailed(
        e.subscriptionId,
        e.message,
        emit,
      ),
      insert: (e) => _insert(e.product, emit),
      update: (e) => _update(e.product, emit),
      delete: (e) => _delete(e.id, emit),
      archive: (e) => _archive(e.id, emit),
      updatePurchaseHistory: (e) => _updatePurchaseHistory(
        id: e.id,
        price: e.price,
        purchasedAt: e.purchasedAt,
        emit: emit,
      ),
      clearMessages: (_) => _clearMessages(emit),
      clearSelection: (_) => _clearSelection(emit),
    );
  }

  Future<int> _beginQuery(
    Emitter<SupplierProductsState> emit, {
    int? activeSupplierId,
  }) async {
    final requestId = ++_requestId;
    _nextSubscriptionId++;
    await _cancelSubscription();
    if (requestId == _requestId) {
      _activeSupplierId = activeSupplierId;
      emit(state.copyWith(
        status: SupplierProductsStatus.loading,
        isLoading: true,
        isWatching: false,
        searchQuery: '',
        errorMessage: null,
        successMessage: null,
      ));
    }
    return requestId;
  }

  Future<void> _failQuery(
    String message,
    Emitter<SupplierProductsState> emit, {
    bool clearSelection = false,
  }) async {
    final requestId = ++_requestId;
    _nextSubscriptionId++;
    await _cancelSubscription();
    if (requestId != _requestId) return;

    _activeSupplierId = null;
    emit(state.copyWith(
      status: SupplierProductsStatus.failure,
      isLoading: false,
      isWatching: false,
      selectedProduct: clearSelection ? null : state.selectedProduct,
      errorMessage: message,
      successMessage: null,
    ));
  }

  String? _productValidationError(
    SupplierProduct product, {
    required bool isUpdate,
  }) {
    final productUnitId = product.productUnitId;
    if ((isUpdate && product.id <= 0) ||
        product.supplierId <= 0 ||
        product.productId <= 0 ||
        (productUnitId != null && productUnitId <= 0)) {
      return 'معرّفات المنتج أو المورد غير صالحة';
    }

    if (!product.purchasePrice.isFinite ||
        product.purchasePrice < 0 ||
        !product.lastPurchasedPrice.isFinite ||
        product.lastPurchasedPrice < 0) {
      return 'السعر يجب أن يكون رقماً صالحاً وغير سالب';
    }

    if (!product.minimumOrderQuantity.isFinite ||
        product.minimumOrderQuantity <= 0 ||
        !product.maximumOrderQuantity.isFinite ||
        product.maximumOrderQuantity < 0 ||
        (product.maximumOrderQuantity > 0 &&
            product.maximumOrderQuantity < product.minimumOrderQuantity)) {
      return 'كميات الطلب غير صالحة';
    }

    if (product.deliveryDays < 0) {
      return 'مدة التوصيل لا يمكن أن تكون سالبة';
    }

    return null;
  }

  // ============================================================
  // Queries
  // ============================================================

  Future<void> _loadBySupplier(
    int supplierId,
    Emitter<SupplierProductsState> emit,
  ) async {
    if (supplierId <= 0) {
      await _failQuery('معرّف المورد غير صالح', emit);
      return;
    }

    final requestId = await _beginQuery(
      emit,
      activeSupplierId: supplierId,
    );
    if (requestId != _requestId) return;

    final result = await _queryUseCases.getBySupplier(supplierId);
    if (requestId != _requestId) return;

    result.match(
      (error) => emit(state.copyWith(
        status: SupplierProductsStatus.failure,
        isLoading: false,
        errorMessage: error.toString(),
      )),
      (products) => emit(state.copyWith(
        status: SupplierProductsStatus.success,
        isLoading: false,
        products: products,
      )),
    );
  }

  Future<void> _loadByProduct(
    int productId,
    Emitter<SupplierProductsState> emit,
  ) async {
    if (productId <= 0) {
      await _failQuery('معرّف المنتج غير صالح', emit);
      return;
    }

    final requestId = await _beginQuery(emit);
    if (requestId != _requestId) return;

    final result = await _queryUseCases.getByProduct(productId);
    if (requestId != _requestId) return;

    result.match(
      (error) => emit(state.copyWith(
        status: SupplierProductsStatus.failure,
        isLoading: false,
        errorMessage: error.toString(),
      )),
      (products) => emit(state.copyWith(
        status: SupplierProductsStatus.success,
        isLoading: false,
        products: products,
      )),
    );
  }

  Future<void> _loadPreferredSuppliers(
    int productId,
    Emitter<SupplierProductsState> emit,
  ) async {
    if (productId <= 0) {
      await _failQuery('معرّف المنتج غير صالح', emit);
      return;
    }

    final requestId = await _beginQuery(emit);
    if (requestId != _requestId) return;

    final result = await _queryUseCases.getPreferredSuppliers(productId);
    if (requestId != _requestId) return;

    result.match(
      (error) => emit(state.copyWith(
        status: SupplierProductsStatus.failure,
        isLoading: false,
        errorMessage: error.toString(),
      )),
      (products) => emit(state.copyWith(
        status: SupplierProductsStatus.success,
        isLoading: false,
        products: products,
      )),
    );
  }

  Future<void> _loadActiveProducts(
    Emitter<SupplierProductsState> emit,
  ) async {
    final requestId = await _beginQuery(emit);
    if (requestId != _requestId) return;

    final result = await _queryUseCases.getActiveProducts();
    if (requestId != _requestId) return;

    result.match(
      (error) => emit(state.copyWith(
        status: SupplierProductsStatus.failure,
        isLoading: false,
        errorMessage: error.toString(),
      )),
      (products) => emit(state.copyWith(
        status: SupplierProductsStatus.success,
        isLoading: false,
        products: products,
      )),
    );
  }

  Future<void> _getById(
    int id,
    Emitter<SupplierProductsState> emit,
  ) async {
    if (id <= 0) {
      await _failQuery(
        'معرّف المنتج غير صالح',
        emit,
        clearSelection: true,
      );
      return;
    }

    final requestId = await _beginQuery(emit);
    if (requestId != _requestId) return;
    emit(state.copyWith(
      selectedProduct: null,
    ));

    final result = await _queryUseCases.getById(id);
    if (requestId != _requestId) return;

    result.match(
      (error) => emit(state.copyWith(
        status: SupplierProductsStatus.failure,
        isLoading: false,
        errorMessage: error.toString(),
      )),
      (product) => emit(state.copyWith(
        status: SupplierProductsStatus.success,
        isLoading: false,
        selectedProduct: product,
      )),
    );
  }

  Future<void> _searchByCode(
    String code,
    Emitter<SupplierProductsState> emit,
  ) async {
    final query = code.trim();
    final requestId = await _beginQuery(emit);
    if (requestId != _requestId) return;

    if (query.isEmpty) {
      if (requestId != _requestId) return;
      emit(state.copyWith(
        searchQuery: '',
        products: const [],
        isLoading: false,
        status: SupplierProductsStatus.success,
        errorMessage: null,
      ));
      return;
    }

    emit(state.copyWith(
      searchQuery: query,
    ));

    final result = await _queryUseCases.searchByCode(query);
    if (requestId != _requestId) return;

    result.match(
      (error) => emit(state.copyWith(
        status: SupplierProductsStatus.failure,
        isLoading: false,
        errorMessage: error.toString(),
      )),
      (products) => emit(state.copyWith(
        status: SupplierProductsStatus.success,
        isLoading: false,
        products: products,
      )),
    );
  }

  // ============================================================
  // Stream
  // ============================================================

  Future<void> _watchBySupplier(
    int supplierId,
    Emitter<SupplierProductsState> emit,
  ) async {
    if (supplierId <= 0) {
      emit(state.copyWith(
        status: SupplierProductsStatus.failure,
        isLoading: false,
        isWatching: false,
        errorMessage: 'معرّف المورد غير صالح',
      ));
      return;
    }

    _requestId++;
    final subscriptionId = ++_nextSubscriptionId;
    await _cancelSubscription();
    if (subscriptionId != _nextSubscriptionId) return;

    _activeSupplierId = supplierId;
    _activeSubscriptionId = subscriptionId;
    emit(state.copyWith(
      status: SupplierProductsStatus.loading,
      isWatching: true,
      isLoading: true,
      errorMessage: null,
      successMessage: null,
    ));

    _subscription = _queryUseCases.watchBySupplier(supplierId).listen(
      (products) {
        if (!isClosed) {
          add(SupplierProductsEvent.streamUpdated(
            subscriptionId: subscriptionId,
            products: products,
          ));
        }
      },
      onError: (Object error) {
        if (!isClosed) {
          add(SupplierProductsEvent.streamFailed(
            subscriptionId: subscriptionId,
            message: error.toString(),
          ));
        }
      },
    );
  }

  Future<void> _onStreamUpdated(
    int subscriptionId,
    List<SupplierProduct> products,
    Emitter<SupplierProductsState> emit,
  ) async {
    if (subscriptionId != _activeSubscriptionId) return;

    emit(state.copyWith(
      status: SupplierProductsStatus.success,
      isLoading: false,
      isWatching: true,
      products: products,
      errorMessage: null,
    ));
  }

  Future<void> _onStreamFailed(
    int subscriptionId,
    String message,
    Emitter<SupplierProductsState> emit,
  ) async {
    if (subscriptionId != _activeSubscriptionId) return;

    await _cancelSubscription();
    if (subscriptionId != _nextSubscriptionId) return;

    emit(state.copyWith(
      status: SupplierProductsStatus.failure,
      isLoading: false,
      isWatching: false,
      errorMessage: message,
    ));
  }

  Future<void> _stopWatching(
    Emitter<SupplierProductsState> emit,
  ) async {
    _requestId++;
    _nextSubscriptionId++;
    await _cancelSubscription();
    _activeSupplierId = null;

    emit(state.copyWith(
      status: SupplierProductsStatus.success,
      isWatching: false,
      isLoading: false,
    ));
  }

  Future<void> _cancelSubscription() async {
    final subscription = _subscription;
    _subscription = null;
    _activeSubscriptionId = null;
    await subscription?.cancel();
  }

  // ============================================================
  // Insert
  // ============================================================

  Future<void> _insert(
    SupplierProduct product,
    Emitter<SupplierProductsState> emit,
  ) async {
    final validationError = _productValidationError(
      product,
      isUpdate: false,
    );
    if (validationError != null) {
      emit(state.copyWith(
        errorMessage: validationError,
        successMessage: null,
      ));
      return;
    }

    emit(state.copyWith(
      isSaving: true,
      errorMessage: null,
      successMessage: null,
    ));

    final result = await _crudUseCases.insert(product);

    result.match(
      (error) => emit(state.copyWith(
        isSaving: false,
        errorMessage: error.toString(),
      )),
      (id) {
        if (id <= 0) {
          emit(state.copyWith(
            isSaving: false,
            errorMessage: 'تعذرت إضافة المنتج للمورد',
          ));
          return;
        }

        emit(state.copyWith(
          isSaving: false,
          successMessage: 'تمت إضافة المنتج للمورد بنجاح',
        ));

        if (_activeSubscriptionId == null &&
            _activeSupplierId == product.supplierId) {
          add(SupplierProductsEvent.loadBySupplier(
            supplierId: product.supplierId,
          ));
        }
      },
    );
  }

  // ============================================================
  // Update
  // ============================================================

  Future<void> _update(
    SupplierProduct product,
    Emitter<SupplierProductsState> emit,
  ) async {
    final validationError = _productValidationError(
      product,
      isUpdate: true,
    );
    if (validationError != null) {
      emit(state.copyWith(
        errorMessage: validationError,
        successMessage: null,
      ));
      return;
    }

    emit(state.copyWith(
      isSaving: true,
      errorMessage: null,
      successMessage: null,
    ));

    final result = await _crudUseCases.update(product);

    result.match(
      (error) => emit(state.copyWith(
        isSaving: false,
        errorMessage: error.toString(),
      )),
      (updated) {
        if (!updated) {
          emit(state.copyWith(
            isSaving: false,
            errorMessage: 'لم يتم تحديث بيانات المنتج',
          ));
          return;
        }

        emit(state.copyWith(
          isSaving: false,
          successMessage: 'تم تحديث بيانات المنتج بنجاح',
          selectedProduct: product,
          products: [
            for (final item in state.products)
              if (item.id == product.id) product else item,
          ],
        ));

        if (_activeSubscriptionId == null &&
            _activeSupplierId == product.supplierId) {
          add(SupplierProductsEvent.loadBySupplier(
            supplierId: product.supplierId,
          ));
        }
      },
    );
  }

  // ============================================================
  // Delete
  // ============================================================

  Future<void> _delete(
    int id,
    Emitter<SupplierProductsState> emit,
  ) async {
    if (id <= 0) {
      emit(state.copyWith(
        errorMessage: 'معرّف المنتج غير صالح',
        successMessage: null,
      ));
      return;
    }

    emit(state.copyWith(
      isDeleting: true,
      errorMessage: null,
      successMessage: null,
    ));

    final result = await _crudUseCases.delete(id);

    result.match(
      (error) => emit(state.copyWith(
        isDeleting: false,
        errorMessage: error.toString(),
      )),
      (deleted) {
        if (deleted <= 0) {
          emit(state.copyWith(
            isDeleting: false,
            errorMessage: 'لم يتم العثور على السجل لحذفه',
          ));
          return;
        }

        emit(state.copyWith(
          isDeleting: false,
          products: state.products.where((item) => item.id != id).toList(),
          selectedProduct:
              state.selectedProduct?.id == id ? null : state.selectedProduct,
          successMessage: 'تم حذف المنتج من المورد بنجاح',
        ));
      },
    );
  }

  // ============================================================
  // Archive
  // ============================================================

  Future<void> _archive(
    int id,
    Emitter<SupplierProductsState> emit,
  ) async {
    if (id <= 0) {
      emit(state.copyWith(
        errorMessage: 'معرّف المنتج غير صالح',
        successMessage: null,
      ));
      return;
    }

    emit(state.copyWith(
      isArchiving: true,
      errorMessage: null,
      successMessage: null,
    ));

    final result = await _crudUseCases.archive(id);

    result.match(
      (error) => emit(state.copyWith(
        isArchiving: false,
        errorMessage: error.toString(),
      )),
      (archived) {
        if (archived <= 0) {
          emit(state.copyWith(
            isArchiving: false,
            errorMessage: 'تعذرت أرشفة المنتج',
          ));
          return;
        }

        emit(state.copyWith(
          isArchiving: false,
          products: state.products.where((item) => item.id != id).toList(),
          selectedProduct:
              state.selectedProduct?.id == id ? null : state.selectedProduct,
          successMessage: 'تمت أرشفة المنتج بنجاح',
        ));
      },
    );
  }

  // ============================================================
  // Purchase History
  // ============================================================

  Future<void> _updatePurchaseHistory({
    required int id,
    required double price,
    required DateTime purchasedAt,
    required Emitter<SupplierProductsState> emit,
  }) async {
    if (id <= 0 || !price.isFinite || price < 0) {
      emit(state.copyWith(
        errorMessage: 'بيانات سجل الشراء غير صالحة',
        successMessage: null,
      ));
      return;
    }

    emit(state.copyWith(
      isUpdatingHistory: true,
      errorMessage: null,
      successMessage: null,
    ));

    final result = await _historyUseCases.updatePurchaseHistory(
      id: id,
      price: price,
      purchasedAt: purchasedAt,
    );

    result.match(
      (error) => emit(state.copyWith(
        isUpdatingHistory: false,
        errorMessage: error.toString(),
      )),
      (updated) {
        if (updated <= 0) {
          emit(state.copyWith(
            isUpdatingHistory: false,
            errorMessage: 'لم يتم تحديث سجل المشتريات',
          ));
          return;
        }

        final selectedProduct = state.selectedProduct;
        emit(state.copyWith(
          isUpdatingHistory: false,
          selectedProduct: selectedProduct != null && selectedProduct.id == id
              ? selectedProduct.copyWith(
                  lastPurchaseAt: purchasedAt,
                  lastPurchasedPrice: price,
                  updatedAt: DateTime.now(),
                )
              : selectedProduct,
          products: [
            for (final product in state.products)
              if (product.id == id)
                product.copyWith(
                  lastPurchaseAt: purchasedAt,
                  lastPurchasedPrice: price,
                  updatedAt: DateTime.now(),
                )
              else
                product,
          ],
          successMessage: 'تم تحديث سجل المشتريات بنجاح',
        ));

        if (_activeSubscriptionId == null && _activeSupplierId != null) {
          add(
            SupplierProductsEvent.loadBySupplier(
              supplierId: _activeSupplierId!,
            ),
          );
        }
      },
    );
  }

  // ============================================================
  // UI
  // ============================================================

  Future<void> _clearMessages(
    Emitter<SupplierProductsState> emit,
  ) async {
    emit(state.copyWith(
      errorMessage: null,
      successMessage: null,
    ));
  }

  Future<void> _clearSelection(
    Emitter<SupplierProductsState> emit,
  ) async {
    emit(state.copyWith(
      selectedProduct: null,
    ));
  }

  // ============================================================
  // Lifecycle
  // ============================================================

  @override
  Future<void> close() async {
    await _cancelSubscription();
    return super.close();
  }
}
