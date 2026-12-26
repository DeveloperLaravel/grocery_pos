import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/tax.dart';

part 'taxes_event.freezed.dart';

@freezed
sealed class TaxEvent with _$TaxEvent {
  // =====================================================
  // LOAD
  // =====================================================

  const factory TaxEvent.loadAll() = _LoadAll;

  const factory TaxEvent.watchAll() = _WatchAll;

  const factory TaxEvent.loadActive() = _LoadActive;

  const factory TaxEvent.watchActive() = _WatchActive;

  // =====================================================
  // GET
  // =====================================================

  const factory TaxEvent.getById(int id) = _GetById;

  const factory TaxEvent.getByCode(String code) = _GetByCode;

  const factory TaxEvent.getDefault() = _GetDefault;

  // =====================================================
  // SEARCH
  // =====================================================

  const factory TaxEvent.search(String query) = _Search;

  // =====================================================
  // CRUD
  // =====================================================

  const factory TaxEvent.create(Tax tax) = _Create;

  const factory TaxEvent.update({
    required int id,
    required Tax tax,
  }) = _Update;

  const factory TaxEvent.setActive({
    required int id,
    required bool active,
  }) = _SetActive;

  const factory TaxEvent.delete(int id) = _Delete;

  // =====================================================
  // UI
  // =====================================================

  const factory TaxEvent.clearMessages() = _ClearMessages;

  // =====================================================
  // STREAM ERROR
  // =====================================================
  const factory TaxEvent.streamUpdated(
    List<Tax> taxes,
  ) = _StreamUpdated;

  const factory TaxEvent.streamFailed(String message) = _StreamFailed;
}
