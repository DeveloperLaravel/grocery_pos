import 'package:grocery_pos/app/di/injection.dart' show getIt;
import 'package:grocery_pos/core/staff/access.dart' show StaffSession;
import 'package:grocery_pos/features/master_data/products/domain/entities/repack.dart';
import '../../../domain/usecases/manage_catalog.dart';
import '../../../domain/entities/catalog.dart';
import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/product_unit.dart';
import '../../domain/usecases/delete_product_unit.dart';
import '../../domain/usecases/get_product_unit_by_id.dart';
import '../../domain/usecases/insert_product_unit.dart';
import '../../domain/usecases/product_units.dart';
import '../../domain/usecases/set_base_product_unit.dart';
import '../../domain/usecases/set_default_product_unit.dart';
import '../../domain/usecases/toggle_product_unit.dart';
import '../../domain/usecases/update_product_unit.dart';
import '../../domain/usecases/watch_product_units.dart';
import 'product_units_event.dart';
import 'product_units_state.dart';

@injectable
class ProductUnitsBloc extends Bloc<ProductUnitsEvent, ProductUnitsState> {
  Future<int> convert(Repack request) => _catalog.convert(request);
  StaffSession get _staff => getIt<StaffSession>();
  bool get manager =>
      getIt.isRegistered<StaffSession>() && _staff.admin && _staff.id != null;
  Repack preview(
    int id,
    ProductOptions o,
    String name,
    int ratio,
    double price,
  ) {
    if (!manager) throw StateError('permission');
    return Repack(id, _staff.id!, _staff.revision, o, name, ratio, price);
  }

  final GetProductUnits _getProductUnits;
  final WatchProductUnits _watchProductUnits;
  final GetProductUnitById _getProductUnitById;
  final InsertProductUnit _insertProductUnit;
  final UpdateProductUnit _updateProductUnit;
  final SetBaseProductUnit _setBaseProductUnit;
  final SetDefaultProductUnit _setDefaultProductUnit;
  final DeleteProductUnit _deleteProductUnit;
  final ToggleProductUnit _toggleProductUnit;

  StreamSubscription<List<ProductUnit>>? _subscription;
  int _watchGeneration = 0;

  final ManageCatalog _catalog;
  Future<ProductOptions> options(int id) => _catalog.options(id);
  Future<void> savePacks(int id, List<PackDraft> units) => _catalog.applyEdits([
    (product: id, units: units, stock: null, active: null),
  ]);
  ProductUnitsBloc(
    this._catalog,
    this._getProductUnits,
    this._watchProductUnits,
    this._getProductUnitById,
    this._insertProductUnit,
    this._updateProductUnit,
    this._setBaseProductUnit,
    this._setDefaultProductUnit,
    this._deleteProductUnit,
    this._toggleProductUnit,
  ) : super(ProductUnitsState.initial()) {
    on<ProductUnitsEvent>(
      _onEvent,
      transformer: (events, mapper) => events.asyncExpand(mapper),
    );
  }

  Future<void> _onEvent(
    ProductUnitsEvent event,
    Emitter<ProductUnitsState> emit,
  ) async {
    switch (event) {
      case LoadProductUnits():
        await _onLoad(event, emit);
      case WatchProductUnitsEvent():
        await _onWatch(event, emit);
      case StopWatchingProductUnits():
        await _onStopWatching(event, emit);
      case ProductUnitsReceived():
        _onUnitsReceived(event, emit);
      case ProductUnitsWatchFailed():
        await _onWatchFailed(event, emit);
      case GetProductUnitByIdEvent():
        await _onGetById(event, emit);
      case InsertProductUnitEvent():
        await _onInsert(event, emit);
      case UpdateProductUnitEvent():
        await _onUpdate(event, emit);
      case SetBaseProductUnitEvent():
        await _onSetBase(event, emit);
      case SetDefaultProductUnitEvent():
        await _onSetDefault(event, emit);
      case DeleteProductUnitEvent():
        await _onDelete(event, emit);
      case ToggleProductUnitEvent():
        await _onToggle(event, emit);
      case ClearProductUnitsMessages():
        _onClearMessages(event, emit);
    }
  }

  // =====================================================
  // LOAD PRODUCT UNITS
  // =====================================================

  Future<void> _onLoad(
    LoadProductUnits event,
    Emitter<ProductUnitsState> emit,
  ) async {
    emit(
      state.copyWith(
        isLoading: true,
        productId: event.productId,
        errorMessage: null,
      ),
    );

    final result = await _getProductUnits(event.productId).run();

    result.fold(
      (error) {
        emit(state.copyWith(isLoading: false, errorMessage: error.toString()));
      },
      (units) {
        emit(
          state.copyWith(
            isLoading: false,
            units: units,
            productId: event.productId,
            errorMessage: null,
          ),
        );
      },
    );
  }

  // =====================================================
  // WATCH PRODUCT UNITS
  // =====================================================

  Future<void> _onWatch(
    WatchProductUnitsEvent event,
    Emitter<ProductUnitsState> emit,
  ) async {
    final generation = ++_watchGeneration;
    await _subscription?.cancel();
    _subscription = null;

    if (isClosed || generation != _watchGeneration) return;

    emit(
      state.copyWith(
        isWatching: true,
        isLoading: true,
        productId: event.productId,
        errorMessage: null,
      ),
    );

    try {
      _subscription = _watchProductUnits(event.productId).listen(
        (units) {
          if (!isClosed && generation == _watchGeneration) {
            add(ProductUnitsEvent.unitsReceived(units));
          }
        },
        onError: (Object error) {
          if (!isClosed && generation == _watchGeneration) {
            add(ProductUnitsEvent.watchFailed(error.toString()));
          }
        },
      );
    } catch (error) {
      emit(
        state.copyWith(
          isWatching: false,
          isLoading: false,
          errorMessage: error.toString(),
        ),
      );
    }
  }

  // =====================================================
  // STOP WATCHING
  // =====================================================

  Future<void> _onStopWatching(
    StopWatchingProductUnits event,
    Emitter<ProductUnitsState> emit,
  ) async {
    ++_watchGeneration;
    await _subscription?.cancel();
    _subscription = null;

    emit(state.copyWith(isWatching: false, isLoading: false));
  }

  // =====================================================
  // STREAM DATA
  // =====================================================

  void _onUnitsReceived(
    ProductUnitsReceived event,
    Emitter<ProductUnitsState> emit,
  ) {
    emit(
      state.copyWith(units: event.units, isLoading: false, errorMessage: null),
    );
  }

  // =====================================================
  // STREAM ERROR
  // =====================================================

  Future<void> _onWatchFailed(
    ProductUnitsWatchFailed event,
    Emitter<ProductUnitsState> emit,
  ) async {
    ++_watchGeneration;
    await _subscription?.cancel();
    _subscription = null;

    emit(
      state.copyWith(
        isLoading: false,
        isWatching: false,
        errorMessage: event.message,
      ),
    );
  }

  // =====================================================
  // GET UNIT BY ID
  // =====================================================

  Future<void> _onGetById(
    GetProductUnitByIdEvent event,
    Emitter<ProductUnitsState> emit,
  ) async {
    emit(
      state.copyWith(isLoading: true, errorMessage: null, selectedUnit: null),
    );

    final result = await _getProductUnitById(event.id).run();

    result.fold(
      (error) {
        emit(state.copyWith(isLoading: false, errorMessage: error.toString()));
      },
      (unit) {
        emit(
          state.copyWith(
            isLoading: false,
            selectedUnit: unit,
            errorMessage: unit == null ? 'الوحدة غير موجودة' : null,
          ),
        );
      },
    );
  }

  // =====================================================
  // INSERT
  // =====================================================

  Future<void> _onInsert(
    InsertProductUnitEvent event,
    Emitter<ProductUnitsState> emit,
  ) async {
    emit(
      state.copyWith(isSaving: true, errorMessage: null, successMessage: null),
    );

    final result = await _insertProductUnit(event.unit).run();

    await result.match(
      (error) async {
        emit(state.copyWith(isSaving: false, errorMessage: error.toString()));
      },
      (id) async {
        emit(
          state.copyWith(
            isSaving: false,
            successMessage: 'تمت إضافة وحدة المنتج بنجاح',
          ),
        );

        await _refreshUnits(event.unit.productId, emit);
      },
    );
  }

  // =====================================================
  // UPDATE
  // =====================================================

  Future<void> _onUpdate(
    UpdateProductUnitEvent event,
    Emitter<ProductUnitsState> emit,
  ) async {
    emit(
      state.copyWith(isSaving: true, errorMessage: null, successMessage: null),
    );

    final result = await _updateProductUnit(event.unit).run();

    await result.match(
      (error) async {
        emit(state.copyWith(isSaving: false, errorMessage: error.toString()));
      },
      (success) async {
        if (!success) {
          emit(
            state.copyWith(
              isSaving: false,
              errorMessage: 'تعذر تحديث وحدة المنتج',
            ),
          );
          return;
        }

        emit(
          state.copyWith(
            isSaving: false,
            successMessage: 'تم تحديث وحدة المنتج بنجاح',
          ),
        );

        await _refreshUnits(event.unit.productId, emit);
      },
    );
  }

  // =====================================================
  // SET BASE UNIT
  // =====================================================

  Future<void> _onSetBase(
    SetBaseProductUnitEvent event,
    Emitter<ProductUnitsState> emit,
  ) async {
    emit(
      state.copyWith(isSaving: true, errorMessage: null, successMessage: null),
    );

    final result = await _setBaseProductUnit(
      productId: event.productId,
      unitId: event.unitId,
    ).run();

    await result.match(
      (error) async {
        emit(state.copyWith(isSaving: false, errorMessage: error.toString()));
      },
      (_) async {
        emit(
          state.copyWith(
            isSaving: false,
            successMessage: 'تم تحديد الوحدة الأساسية بنجاح',
          ),
        );

        await _refreshUnits(event.productId, emit);
      },
    );
  }

  // =====================================================
  // SET DEFAULT UNIT
  // =====================================================

  Future<void> _onSetDefault(
    SetDefaultProductUnitEvent event,
    Emitter<ProductUnitsState> emit,
  ) async {
    emit(
      state.copyWith(isSaving: true, errorMessage: null, successMessage: null),
    );

    final result = await _setDefaultProductUnit(
      productId: event.productId,
      unitId: event.unitId,
    ).run();

    await result.match(
      (error) async {
        emit(state.copyWith(isSaving: false, errorMessage: error.toString()));
      },
      (_) async {
        emit(
          state.copyWith(
            isSaving: false,
            successMessage: 'تم تحديد الوحدة الافتراضية بنجاح',
          ),
        );

        await _refreshUnits(event.productId, emit);
      },
    );
  }

  // =====================================================
  // DELETE
  // =====================================================

  Future<void> _onDelete(
    DeleteProductUnitEvent event,
    Emitter<ProductUnitsState> emit,
  ) async {
    emit(
      state.copyWith(
        isDeleting: true,
        errorMessage: null,
        successMessage: null,
      ),
    );

    final productId = state.productId;

    final result = await _deleteProductUnit(event.id).run();

    await result.match(
      (error) async {
        emit(state.copyWith(isDeleting: false, errorMessage: error.toString()));
      },
      (success) async {
        if (!success) {
          emit(
            state.copyWith(
              isDeleting: false,
              errorMessage: 'تعذر حذف وحدة المنتج',
            ),
          );
          return;
        }

        emit(
          state.copyWith(
            isDeleting: false,
            selectedUnit: null,
            successMessage: 'تم حذف وحدة المنتج بنجاح',
          ),
        );

        if (productId != null) {
          await _refreshUnits(productId, emit);
        }
      },
    );
  }

  // =====================================================
  // TOGGLE ACTIVE
  // =====================================================

  Future<void> _onToggle(
    ToggleProductUnitEvent event,
    Emitter<ProductUnitsState> emit,
  ) async {
    emit(
      state.copyWith(isSaving: true, errorMessage: null, successMessage: null),
    );

    final result = await _toggleProductUnit(
      id: event.id,
      isActive: event.isActive,
    ).run();

    await result.match(
      (error) async {
        emit(state.copyWith(isSaving: false, errorMessage: error.toString()));
      },
      (success) async {
        if (!success) {
          emit(
            state.copyWith(
              isSaving: false,
              errorMessage: 'تعذر تغيير حالة وحدة المنتج',
            ),
          );
          return;
        }

        emit(
          state.copyWith(
            isSaving: false,
            successMessage: event.isActive
                ? 'تم تفعيل الوحدة بنجاح'
                : 'تم إيقاف الوحدة بنجاح',
          ),
        );

        final productId = state.productId;

        if (productId != null) {
          await _refreshUnits(productId, emit);
        }
      },
    );
  }

  // =====================================================
  // REFRESH
  // =====================================================

  Future<void> _refreshUnits(
    int productId,
    Emitter<ProductUnitsState> emit,
  ) async {
    final result = await _getProductUnits(productId).run();

    result.fold(
      (error) {
        emit(state.copyWith(errorMessage: error.toString()));
      },
      (units) {
        emit(state.copyWith(units: units, productId: productId));
      },
    );
  }

  // =====================================================
  // CLEAR MESSAGES
  // =====================================================

  void _onClearMessages(
    ClearProductUnitsMessages event,
    Emitter<ProductUnitsState> emit,
  ) {
    emit(state.copyWith(errorMessage: null, successMessage: null));
  }

  // =====================================================
  // CLOSE
  // =====================================================

  @override
  Future<void> close() async {
    ++_watchGeneration;
    await _subscription?.cancel();
    _subscription = null;
    return super.close();
  }
}
