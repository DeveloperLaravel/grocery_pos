
import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/store.dart';
import '../../domain/usecases/store_crud_usecases.dart';
import '../../domain/usecases/store_query_usecases.dart';
import '../../domain/usecases/store_statistics_usecases.dart';
import '../../domain/usecases/watch_stores.dart';

import 'stores_event.dart';
import 'stores_state.dart';

@injectable
class StoresBloc extends Bloc<StoresEvent, StoresState> {
  final StoreCrudUseCases _crudUseCases;
  final StoreQueryUseCases _queryUseCases;
  final StoreWatchUseCases _watchUseCases;
  final StoreStatisticsUseCases _statisticsUseCases;

  StreamSubscription<List<Store>>? _storesSubscription;
  int _watchGeneration = 0;

  StoresBloc(
    this._crudUseCases,
    this._queryUseCases,
    this._watchUseCases,
    this._statisticsUseCases,
  ) : super(const StoresState()) {
    on<StoresEvent>(
      _onEvent,
      transformer: (events, mapper) => events.asyncExpand(mapper),
    );
  }

  Future<void> _onEvent(
    StoresEvent event,
    Emitter<StoresState> emit,
  ) async {
    await event.map<Future<void>>(
      loadAll: (event) => _onLoadAll(event, emit),
      loadActive: (event) => _onLoadActive(event, emit),
      getById: (event) => _onGetById(event, emit),
      getMain: (event) => _onGetMain(event, emit),
      watchAll: (event) => _onWatchAll(event, emit),
      watchActive: (event) => _onWatchActive(event, emit),
      stopWatching: (event) => _onStopWatching(event, emit),
      streamUpdated: (event) => _onStreamUpdated(event, emit),
      streamFailed: (event) => _onStreamFailed(event, emit),
      streamDone: (event) => _onStreamDone(event, emit),
      create: (event) => _onCreate(event, emit),
      update: (event) => _onUpdate(event, emit),
      activate: (event) => _onActivate(event, emit),
      deactivate: (event) => _onDeactivate(event, emit),
      setMain: (event) => _onSetMain(event, emit),
      checkName: (event) => _onCheckName(event, emit),
      checkCode: (event) => _onCheckCode(event, emit),
      count: (event) => _onCount(event, emit),
      countActive: (event) => _onCountActive(event, emit),
    );
  }

  // =====================================================
  // Error Helper
  // =====================================================

  void _emitError(
    Emitter<StoresState> emit,
    Object error,
  ) {
    emit(
      state.copyWith(
        status: StoresStatus.failure,
        errorMessage: _errorMessage(error),
        successMessage: null,
      ),
    );
  }

  String _errorMessage(Object error) {
    final message = error.toString();
    return message.startsWith('Exception: ')
        ? message.substring('Exception: '.length)
        : message;
  }

  void _emitSuccess(
    Emitter<StoresState> emit, {
    String? message,
  }) {
    emit(
      state.copyWith(
        status: StoresStatus.success,
        errorMessage: null,
        successMessage: message,
      ),
    );
  }

  // =====================================================
  // Load All
  // =====================================================

  Future<void> _onLoadAll(
    LoadAllStoresEvent event,
    Emitter<StoresState> emit,
  ) async {
    emit(
      state.copyWith(
        status: StoresStatus.loading,
        errorMessage: null,
      ),
    );

    final result = await _queryUseCases.getAllStores();

    result.fold(
      (error) => _emitError(emit, error),
      (stores) {
        emit(
          state.copyWith(
            status: StoresStatus.success,
            stores: stores,
            errorMessage: null,
          ),
        );
      },
    );
  }

  // =====================================================
  // Load Active
  // =====================================================

  Future<void> _onLoadActive(
    LoadActiveStoresEvent event,
    Emitter<StoresState> emit,
  ) async {
    emit(
      state.copyWith(
        status: StoresStatus.loading,
        errorMessage: null,
      ),
    );

    final result = await _queryUseCases.getActiveStores();

    result.fold(
      (error) => _emitError(emit, error),
      (stores) {
        emit(
          state.copyWith(
            status: StoresStatus.success,
            activeStores: stores,
            errorMessage: null,
          ),
        );
      },
    );
  }

  // =====================================================
  // Get By ID
  // =====================================================

  Future<void> _onGetById(
    GetStoreByIdEvent event,
    Emitter<StoresState> emit,
  ) async {
    emit(
      state.copyWith(
        status: StoresStatus.loading,
        selectedStore: null,
      ),
    );

    final result = await _queryUseCases.getStoreById(event.id);

    result.fold(
      (error) => _emitError(emit, error),
      (store) {
        emit(
          state.copyWith(
            status: StoresStatus.success,
            selectedStore: store,
          ),
        );
      },
    );
  }

  // =====================================================
  // Get Main Store
  // =====================================================

  Future<void> _onGetMain(
    GetMainStoreEvent event,
    Emitter<StoresState> emit,
  ) async {
    emit(
      state.copyWith(
        status: StoresStatus.loading,
        errorMessage: null,
      ),
    );

    final result = await _queryUseCases.getMainStore();

    result.fold(
      (error) => _emitError(emit, error),
      (store) {
        emit(
          state.copyWith(
            status: StoresStatus.success,
            mainStore: store,
            errorMessage: null,
          ),
        );
      },
    );
  }

  // =====================================================
  // Watch All
  // =====================================================

  Future<void> _onWatchAll(
    WatchAllStoresEvent event,
    Emitter<StoresState> emit,
  ) async {
    await _startWatching(activeOnly: false, emit: emit);
  }

  // =====================================================
  // Watch Active
  // =====================================================

  Future<void> _onWatchActive(
    WatchActiveStoresEvent event,
    Emitter<StoresState> emit,
  ) async {
    await _startWatching(activeOnly: true, emit: emit);
  }

  Future<void> _startWatching({
    required bool activeOnly,
    required Emitter<StoresState> emit,
  }) async {
    final subscriptionId = ++_watchGeneration;
    final previousSubscription = _storesSubscription;
    _storesSubscription = null;

    try {
      await previousSubscription?.cancel();
    } on Exception catch (error) {
      if (subscriptionId == _watchGeneration) {
        emit(
          state.copyWith(
            status: StoresStatus.failure,
            isWatching: false,
            errorMessage: _errorMessage(error),
            successMessage: null,
          ),
        );
      }
      return;
    }

    if (isClosed || subscriptionId != _watchGeneration) return;

    emit(
      state.copyWith(
        status: StoresStatus.loading,
        isWatching: true,
        errorMessage: null,
        successMessage: null,
      ),
    );

    try {
      final stream = activeOnly
          ? _watchUseCases.watchActive()
          : _watchUseCases.watchAll();

      _storesSubscription = stream.listen(
        (stores) {
          if (!isClosed) {
            add(
              StoresEvent.streamUpdated(
                subscriptionId: subscriptionId,
                activeOnly: activeOnly,
                stores: stores,
              ),
            );
          }
        },
        onError: (Object error) {
          if (!isClosed) {
            add(
              StoresEvent.streamFailed(
                subscriptionId: subscriptionId,
                message: _errorMessage(error),
              ),
            );
          }
        },
        onDone: () {
          if (!isClosed) {
            add(
              StoresEvent.streamDone(subscriptionId: subscriptionId),
            );
          }
        },
      );
    } on Exception catch (error) {
      if (subscriptionId == _watchGeneration) {
        _storesSubscription = null;
        emit(
          state.copyWith(
            status: StoresStatus.failure,
            isWatching: false,
            errorMessage: _errorMessage(error),
            successMessage: null,
          ),
        );
      }
    }
  }

  Future<void> _onStreamUpdated(
    StoresStreamUpdatedEvent event,
    Emitter<StoresState> emit,
  ) async {
    if (event.subscriptionId != _watchGeneration) return;

    if (event.activeOnly) {
      emit(
        state.copyWith(
          status: StoresStatus.success,
          activeStores: event.stores,
          activeCount: event.stores.length,
          isWatching: true,
          errorMessage: null,
        ),
      );
      return;
    }

    final activeStores =
        event.stores.where((store) => store.isActive).toList(growable: false);
    Store? mainStore;
    for (final store in activeStores) {
      if (store.isMain) {
        mainStore = store;
        break;
      }
    }

    emit(
      state.copyWith(
        status: StoresStatus.success,
        stores: event.stores,
        activeStores: activeStores,
        mainStore: mainStore,
        totalCount: event.stores.length,
        activeCount: activeStores.length,
        isWatching: true,
        errorMessage: null,
      ),
    );
  }

  Future<void> _onStreamFailed(
    StoresStreamFailedEvent event,
    Emitter<StoresState> emit,
  ) async {
    if (event.subscriptionId != _watchGeneration) return;

    _watchGeneration++;
    final subscription = _storesSubscription;
    _storesSubscription = null;
    await subscription?.cancel();

    emit(
      state.copyWith(
        status: StoresStatus.failure,
        isWatching: false,
        errorMessage: event.message,
        successMessage: null,
      ),
    );
  }

  Future<void> _onStreamDone(
    StoresStreamDoneEvent event,
    Emitter<StoresState> emit,
  ) async {
    if (event.subscriptionId != _watchGeneration) return;

    _watchGeneration++;
    _storesSubscription = null;
    emit(
      state.copyWith(
        status: StoresStatus.success,
        isWatching: false,
      ),
    );
  }

  // =====================================================
  // Stop Watching
  // =====================================================

  Future<void> _onStopWatching(
    StopWatchingStoresEvent event,
    Emitter<StoresState> emit,
  ) async {
    _watchGeneration++;
    final subscription = _storesSubscription;
    _storesSubscription = null;
    await subscription?.cancel();

    emit(
      state.copyWith(
        status: state.status == StoresStatus.loading
            ? StoresStatus.success
            : state.status,
        isWatching: false,
      ),
    );
  }

  // =====================================================
  // Create
  // =====================================================

  Future<void> _onCreate(
    CreateStoreEvent event,
    Emitter<StoresState> emit,
  ) async {
    emit(
      state.copyWith(
        status: StoresStatus.loading,
        errorMessage: null,
        successMessage: null,
      ),
    );

    final result = await _crudUseCases.createStore(event.params);

    await result.fold(
      (error) async {
        _emitError(emit, error);
      },
      (id) async {
        if (id <= 0) {
          _emitError(
            emit,
            Exception('تعذر إنشاء المخزن.'),
          );
          return;
        }

        _emitSuccess(
          emit,
          message: 'تم إنشاء المخزن بنجاح.',
        );

        await _refreshStores(emit, clearSelection: true);
      },
    );
  }

  // =====================================================
  // Update
  // =====================================================

  Future<void> _onUpdate(
    UpdateStoreEvent event,
    Emitter<StoresState> emit,
  ) async {
    emit(
      state.copyWith(
        status: StoresStatus.loading,
        errorMessage: null,
        successMessage: null,
      ),
    );

    final result = await _crudUseCases.updateStore(event.params);

    await result.fold(
      (error) async {
        _emitError(emit, error);
      },
      (updated) async {
        if (!updated) {
          _emitError(
            emit,
            Exception('لم يتم تعديل المخزن.'),
          );
          return;
        }

        _emitSuccess(
          emit,
          message: 'تم تعديل المخزن بنجاح.',
        );

        await _refreshStores(emit);
      },
    );
  }

  // =====================================================
  // Activate
  // =====================================================

  Future<void> _onActivate(
    ActivateStoreEvent event,
    Emitter<StoresState> emit,
  ) async {
    emit(
      state.copyWith(
        status: StoresStatus.loading,
        errorMessage: null,
        successMessage: null,
      ),
    );

    final result = await _crudUseCases.activateStore(event.id);

    await result.fold(
      (error) async {
        _emitError(emit, error);
      },
      (count) async {
        if (count == 0) {
          _emitError(
            emit,
            Exception('المخزن غير موجود.'),
          );
          return;
        }

        _emitSuccess(
          emit,
          message: 'تم تفعيل المخزن بنجاح.',
        );

        await _refreshStores(emit);
      },
    );
  }

  // =====================================================
  // Deactivate
  // =====================================================

  Future<void> _onDeactivate(
    DeactivateStoreEvent event,
    Emitter<StoresState> emit,
  ) async {
    emit(
      state.copyWith(
        status: StoresStatus.loading,
        errorMessage: null,
        successMessage: null,
      ),
    );

    final result = await _crudUseCases.deactivateStore(event.id);

    await result.fold(
      (error) async {
        _emitError(emit, error);
      },
      (count) async {
        if (count == 0) {
          _emitError(
            emit,
            Exception('المخزن غير موجود.'),
          );
          return;
        }

        _emitSuccess(
          emit,
          message: 'تم تعطيل المخزن بنجاح.',
        );

        await _refreshStores(emit);
      },
    );
  }

  // =====================================================
  // Set Main
  // =====================================================

  Future<void> _onSetMain(
    SetMainStoreEvent event,
    Emitter<StoresState> emit,
  ) async {
    emit(
      state.copyWith(
        status: StoresStatus.loading,
        errorMessage: null,
        successMessage: null,
      ),
    );

    final result = await _crudUseCases.setMainStore(event.id);

    await result.fold(
      (error) async {
        _emitError(emit, error);
      },
      (_) async {
        _emitSuccess(
          emit,
          message: 'تم تعيين المخزن الرئيسي بنجاح.',
        );

        await _refreshStores(emit);
      },
    );
  }

  // =====================================================
  // Check Name
  // =====================================================

  Future<void> _onCheckName(
    CheckStoreNameEvent event,
    Emitter<StoresState> emit,
  ) async {
    emit(
      state.copyWith(
        storeNameExists: null,
        errorMessage: null,
      ),
    );

    final result = await _statisticsUseCases.checkStoreNameExists(
      event.name,
      excludedId: event.excludedId,
    );

    result.fold(
      (error) => _emitError(emit, error),
      (exists) {
        emit(
          state.copyWith(
            storeNameExists: exists,
            errorMessage: null,
          ),
        );
      },
    );
  }

  // =====================================================
  // Check Code
  // =====================================================

  Future<void> _onCheckCode(
    CheckStoreCodeEvent event,
    Emitter<StoresState> emit,
  ) async {
    emit(
      state.copyWith(
        storeCodeExists: null,
        errorMessage: null,
      ),
    );

    final result = await _statisticsUseCases.checkStoreCodeExists(
      event.code,
      excludedId: event.excludedId,
    );

    result.fold(
      (error) => _emitError(emit, error),
      (exists) {
        emit(
          state.copyWith(
            storeCodeExists: exists,
            errorMessage: null,
          ),
        );
      },
    );
  }

  // =====================================================
  // Count All
  // =====================================================

  Future<void> _onCount(
    CountStoresEvent event,
    Emitter<StoresState> emit,
  ) async {
    final result = await _statisticsUseCases.countStores();

    result.fold(
      (error) => _emitError(emit, error),
      (count) {
        emit(
          state.copyWith(
            totalCount: count,
            errorMessage: null,
          ),
        );
      },
    );
  }

  // =====================================================
  // Count Active
  // =====================================================

  Future<void> _onCountActive(
    CountActiveStoresEvent event,
    Emitter<StoresState> emit,
  ) async {
    final result = await _statisticsUseCases.countActiveStores();

    result.fold(
      (error) => _emitError(emit, error),
      (count) {
        emit(
          state.copyWith(
            activeCount: count,
            errorMessage: null,
          ),
        );
      },
    );
  }

  // =====================================================
  // Refresh
  // =====================================================


  Future<void> _refreshStores(
    Emitter<StoresState> emit, {
    bool clearSelection = false,
  }) async {
    final result = await _queryUseCases.getAllStores();

    result.fold(
      (error) => _emitError(emit, error),
      (stores) {
        final activeStores = stores
            .where((store) => store.isActive)
            .toList(growable: false);

        Store? mainStore;
        for (final store in activeStores) {
          if (store.isMain) {
            mainStore = store;
            break;
          }
        }

        Store? selectedStore;
        final selectedId = state.selectedStore?.id;
        if (!clearSelection && selectedId != null) {
          for (final store in stores) {
            if (store.id == selectedId) {
              selectedStore = store;
              break;
            }
          }
        }

        emit(
          state.copyWith(
            status: StoresStatus.success,
            stores: stores,
            activeStores: activeStores,
            mainStore: mainStore,
            totalCount: stores.length,
            activeCount: activeStores.length,
            selectedStore: selectedStore,
            errorMessage: null,
            successMessage: null,
          ),
        );
      },
    );
  }


  // =====================================================
  // Close
  // =====================================================

  @override
  Future<void> close() async {
    _watchGeneration++;
    final subscription = _storesSubscription;
    _storesSubscription = null;
    await subscription?.cancel();
    return super.close();
  }
}
