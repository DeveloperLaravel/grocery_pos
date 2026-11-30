import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/store.dart';

part 'stores_state.freezed.dart';

enum StoresStatus {
  initial,
  loading,
  success,
  failure,
}

@freezed
abstract class StoresState with _$StoresState {
  const factory StoresState({
    @Default(StoresStatus.initial)
    StoresStatus status,

    @Default([])
    List<Store> stores,

    @Default([])
    List<Store> activeStores,

    Store? selectedStore,

    Store? mainStore,

    @Default(0)
    int totalCount,

    @Default(0)
    int activeCount,

    bool? storeNameExists,

    bool? storeCodeExists,

    @Default(false)
    bool isWatching,

    String? errorMessage,

    String? successMessage,
  }) = _StoresState;

  const StoresState._();

  bool get isLoading => status == StoresStatus.loading;

  bool get hasError => status == StoresStatus.failure;

  bool get hasStores => stores.isNotEmpty;

  bool get hasActiveStores => activeStores.isNotEmpty;
}
