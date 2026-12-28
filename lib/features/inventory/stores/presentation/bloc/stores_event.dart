import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/store.dart';
import '../../domain/entities/create_store_params.dart';
import '../../domain/entities/update_store_params.dart';

part 'stores_event.freezed.dart';

@freezed
sealed class StoresEvent with _$StoresEvent {
  // Queries
  const factory StoresEvent.loadAll() = LoadAllStoresEvent;

  const factory StoresEvent.loadActive() = LoadActiveStoresEvent;

  const factory StoresEvent.getById({
    required int id,
  }) = GetStoreByIdEvent;

  const factory StoresEvent.getMain() = GetMainStoreEvent;

  // Streams
  const factory StoresEvent.watchAll() = WatchAllStoresEvent;

  const factory StoresEvent.watchActive() = WatchActiveStoresEvent;

  const factory StoresEvent.stopWatching() = StopWatchingStoresEvent;

  const factory StoresEvent.streamUpdated({
    required int subscriptionId,
    required bool activeOnly,
    required List<Store> stores,
  }) = StoresStreamUpdatedEvent;

  const factory StoresEvent.streamFailed({
    required int subscriptionId,
    required String message,
  }) = StoresStreamFailedEvent;

  const factory StoresEvent.streamDone({
    required int subscriptionId,
  }) = StoresStreamDoneEvent;

  // CRUD
  const factory StoresEvent.create({
    required CreateStoreParams params,
  }) = CreateStoreEvent;

  const factory StoresEvent.update({
    required UpdateStoreParams params,
  }) = UpdateStoreEvent;

  // Status
  const factory StoresEvent.activate({
    required int id,
  }) = ActivateStoreEvent;

  const factory StoresEvent.deactivate({
    required int id,
  }) = DeactivateStoreEvent;

  // Main Store
  const factory StoresEvent.setMain({
    required int id,
  }) = SetMainStoreEvent;

  // Validation
  const factory StoresEvent.checkName({
    required String name,
    int? excludedId,
  }) = CheckStoreNameEvent;

  const factory StoresEvent.checkCode({
    required String code,
    int? excludedId,
  }) = CheckStoreCodeEvent;

  // Statistics
  const factory StoresEvent.count() = CountStoresEvent;

  const factory StoresEvent.countActive() = CountActiveStoresEvent;
}
