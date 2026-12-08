
import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/product_barcode.dart';

import '../../domain/usecases/get_barcode_usecase.dart';
import '../../domain/usecases/get_product_barcodes_usecase.dart';
import '../../domain/usecases/insert_product_barcode_usecase.dart';
import '../../domain/usecases/update_product_barcode_usecase.dart';
import '../../domain/usecases/watch_product_barcodes_usecase.dart';

import '../../../products/domain/usecases/barcodes/delete_product_barcode_usecase.dart';
import '../../../products/domain/usecases/barcodes/set_default_barcode_usecase.dart';
import '../../../products/domain/usecases/barcodes/toggle_product_barcode_usecase.dart';

import 'product_barcodes_event.dart';
import 'product_barcodes_state.dart';

@injectable
class ProductBarcodesBloc
    extends Bloc<ProductBarcodesEvent, ProductBarcodesState> {
  final GetProductBarcodesUseCase _getProductBarcodes;
  final WatchProductBarcodesUseCase _watchProductBarcodes;
  final GetBarcodeUseCase _getBarcode;
  final InsertProductBarcodeUseCase _insertProductBarcode;
  final UpdateProductBarcodeUseCase _updateProductBarcode;
  final DeleteProductBarcodeUseCase _deleteProductBarcode;
  final SetDefaultBarcodeUseCase _setDefaultBarcode;
  final ToggleProductBarcodeUseCase _toggleProductBarcode;

  StreamSubscription<List<ProductBarcode>>? _subscription;

  int? _watchedProductId;

  ProductBarcodesBloc({
    required GetProductBarcodesUseCase getProductBarcodes,
    required WatchProductBarcodesUseCase watchProductBarcodes,
    required GetBarcodeUseCase getBarcode,
    required InsertProductBarcodeUseCase insertProductBarcode,
    required UpdateProductBarcodeUseCase updateProductBarcode,
    required DeleteProductBarcodeUseCase deleteProductBarcode,
    required SetDefaultBarcodeUseCase setDefaultBarcode,
    required ToggleProductBarcodeUseCase toggleProductBarcode,
  })  : _getProductBarcodes = getProductBarcodes,
        _watchProductBarcodes = watchProductBarcodes,
        _getBarcode = getBarcode,
        _insertProductBarcode = insertProductBarcode,
        _updateProductBarcode = updateProductBarcode,
        _deleteProductBarcode = deleteProductBarcode,
        _setDefaultBarcode = setDefaultBarcode,
        _toggleProductBarcode = toggleProductBarcode,
        super(const ProductBarcodesState()) {
    on<LoadProductBarcodes>(_onLoad);
    on<WatchProductBarcodes>(_onWatch);
    on<ProductBarcodesDataChanged>(_onDataChanged);
    on<GetBarcode>(_onGetBarcode);
    on<InsertProductBarcode>(_onInsert);
    on<UpdateProductBarcode>(_onUpdate);
    on<DeleteProductBarcode>(_onDelete);
    on<SetDefaultBarcode>(_onSetDefault);
    on<ToggleProductBarcode>(_onToggle);
    on<ClearSelectedBarcode>(_onClearSelected);
    on<ProductBarcodesWatchError>(_onWatchError);
  }

  // ==================================================
  // LOAD
  // ==================================================

  Future<void> _onLoad(
    LoadProductBarcodes event,
    Emitter<ProductBarcodesState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
      successMessage: null,
    ));

    try {
      final result = await _getProductBarcodes(event.productId);

      if (emit.isDone) return;

      emit(state.copyWith(
        isLoading: false,
        barcodes: result,
      ));
    } catch (e) {
      if (emit.isDone) return;

      emit(state.copyWith(
        isLoading: false,
        errorMessage: _error(e),
      ));
    }
  }

  // ==================================================
  // WATCH
  // ==================================================

  Future<void> _onWatch(
    WatchProductBarcodes event,
    Emitter<ProductBarcodesState> emit,
  ) async {
    await _subscription?.cancel();

    _watchedProductId = event.productId;

    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
      successMessage: null,
    ));

    try {
      _subscription = _watchProductBarcodes(event.productId).listen(
        (barcodes) {
          if (!isClosed && _watchedProductId == event.productId) {
            add(ProductBarcodesEvent.dataChanged(
              barcodes: barcodes,
            ));
          }
        },
        onError: (Object error, StackTrace stackTrace) {
          if (!isClosed && _watchedProductId == event.productId) {
            add(ProductBarcodesEvent.watchError(
              message: _error(error),
            ));
          }
        },
      );
    } catch (e) {
      if (emit.isDone) return;

      emit(state.copyWith(
        isLoading: false,
        errorMessage: _error(e),
      ));
    }
  }

  // ==================================================
  // STREAM DATA CHANGED
  // ==================================================

  void _onDataChanged(
    ProductBarcodesDataChanged event,
    Emitter<ProductBarcodesState> emit,
  ) {
    emit(state.copyWith(
      isLoading: false,
      barcodes: event.barcodes,
      errorMessage: null,
    ));
  }

  // ==================================================
  // SEARCH BARCODE
  // ==================================================

  Future<void> _onGetBarcode(
    GetBarcode event,
    Emitter<ProductBarcodesState> emit,
  ) async {
    emit(state.copyWith(
      isSearching: true,
      selectedBarcode: null,
      errorMessage: null,
    ));

    try {
      final result = await _getBarcode(event.barcode.trim());

      if (emit.isDone) return;

      emit(state.copyWith(
        isSearching: false,
        selectedBarcode: result,
      ));
    } catch (e) {
      if (emit.isDone) return;

      emit(state.copyWith(
        isSearching: false,
        errorMessage: _error(e),
      ));
    }
  }

  // ==================================================
  // INSERT
  // ==================================================

  Future<void> _onInsert(
    InsertProductBarcode event,
    Emitter<ProductBarcodesState> emit,
  ) async {
    emit(state.copyWith(
      isSaving: true,
      errorMessage: null,
      successMessage: null,
    ));

    try {
      final barcodeValue = event.barcode.barcode.trim();

      if (barcodeValue.isEmpty) {
        emit(state.copyWith(
          isSaving: false,
          errorMessage: 'يرجى إدخال الباركود',
        ));
        return;
      }

      final existing = await _getBarcode(barcodeValue);

      if (emit.isDone) return;

      if (existing != null) {
        emit(state.copyWith(
          isSaving: false,
          errorMessage: 'هذا الباركود مستخدم مسبقاً',
        ));
        return;
      }

      await _insertProductBarcode(event.barcode);

      if (emit.isDone) return;

      emit(state.copyWith(
        isSaving: false,
        successMessage: 'تمت إضافة الباركود بنجاح',
      ));
    } catch (e) {
      if (emit.isDone) return;

      emit(state.copyWith(
        isSaving: false,
        errorMessage: _error(e),
      ));
    }
  }

  // ==================================================
  // UPDATE
  // ==================================================

  Future<void> _onUpdate(
    UpdateProductBarcode event,
    Emitter<ProductBarcodesState> emit,
  ) async {
    emit(state.copyWith(
      isSaving: true,
      errorMessage: null,
      successMessage: null,
    ));

    try {
      final barcodeValue = event.barcode.barcode.trim();

      if (barcodeValue.isEmpty) {
        emit(state.copyWith(
          isSaving: false,
          errorMessage: 'يرجى إدخال الباركود',
        ));
        return;
      }

      final existing = await _getBarcode(barcodeValue);

      if (emit.isDone) return;

      if (existing != null && existing.id != event.barcode.id) {
        emit(state.copyWith(
          isSaving: false,
          errorMessage: 'هذا الباركود مستخدم مسبقاً',
        ));
        return;
      }

      final success = await _updateProductBarcode(event.barcode);

      if (emit.isDone) return;

      emit(state.copyWith(
        isSaving: false,
        successMessage: success
            ? 'تم تعديل الباركود بنجاح'
            : null,
        errorMessage: success ? null : 'تعذر تعديل الباركود',
      ));
    } catch (e) {
      if (emit.isDone) return;

      emit(state.copyWith(
        isSaving: false,
        errorMessage: _error(e),
      ));
    }
  }

  // ==================================================
  // DELETE
  // ==================================================

Future<void> _onDelete(
  DeleteProductBarcode event,
  Emitter<ProductBarcodesState> emit,
) async {
  emit(state.copyWith(
    isDeleting: true,
    errorMessage: null,
    successMessage: null,
  ));

  try {
    final deletedRows = await _deleteProductBarcode(event.id);

    if (emit.isDone) return;

    final success = deletedRows > 0;

    emit(state.copyWith(
      isDeleting: false,
      successMessage: success ? 'تم حذف الباركود بنجاح' : null,
      errorMessage: success ? null : 'تعذر حذف الباركود',
    ));
  } catch (e) {
    if (emit.isDone) return;

    emit(state.copyWith(
      isDeleting: false,
      errorMessage: _error(e),
    ));
  }
}
  // ==================================================
  // SET DEFAULT
  // ==================================================

  Future<void> _onSetDefault(
    SetDefaultBarcode event,
    Emitter<ProductBarcodesState> emit,
  ) async {
    emit(state.copyWith(
      isSaving: true,
      errorMessage: null,
      successMessage: null,
    ));

    try {
      await _setDefaultBarcode(
        productId: event.productId,
        barcodeId: event.barcodeId,
      );

      if (emit.isDone) return;

      emit(state.copyWith(
        isSaving: false,
        successMessage: 'تم تعيين الباركود الافتراضي بنجاح',
      ));
    } catch (e) {
      if (emit.isDone) return;

      emit(state.copyWith(
        isSaving: false,
        errorMessage: _error(e),
      ));
    }
  }

  // ==================================================
  // TOGGLE
  // ==================================================

Future<void> _onToggle(
  ToggleProductBarcode event,
  Emitter<ProductBarcodesState> emit,
) async {
  emit(state.copyWith(
    isSaving: true,
    errorMessage: null,
    successMessage: null,
  ));

  try {
    await _toggleProductBarcode(
      id: event.id,
      isActive: event.isActive,
    );

    if (emit.isDone) return;

    emit(state.copyWith(
      isSaving: false,
      successMessage: 'تم تحديث حالة الباركود بنجاح',
      errorMessage: null,
    ));
  } catch (e) {
    if (emit.isDone) return;

    emit(state.copyWith(
      isSaving: false,
      successMessage: null,
      errorMessage: _error(e),
    ));
  }
}
  // ==================================================
  // CLEAR SELECTED BARCODE
  // ==================================================

  void _onClearSelected(
    ClearSelectedBarcode event,
    Emitter<ProductBarcodesState> emit,
  ) {
    emit(state.copyWith(
      selectedBarcode: null,
      errorMessage: null,
    ));
  }

  // ==================================================
  // WATCH ERROR
  // ==================================================

  void _onWatchError(
    ProductBarcodesWatchError event,
    Emitter<ProductBarcodesState> emit,
  ) {
    emit(state.copyWith(
      isLoading: false,
      errorMessage: event.message,
    ));
  }

  // ==================================================
  // ERROR
  // ==================================================

  String _error(Object error) {
    return error.toString().replaceFirst('Exception: ', '');
  }

  // ==================================================
  // CLOSE
  // ==================================================

  @override
  Future<void> close() async {
    _watchedProductId = null;
    await _subscription?.cancel();
    return super.close();
  }
}
