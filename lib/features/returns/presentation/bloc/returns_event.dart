import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/return_entity.dart';

part 'returns_event.freezed.dart';

@freezed
sealed class ReturnsEvent with _$ReturnsEvent {
  // =====================================================
  // QUERY
  // =====================================================

  const factory ReturnsEvent.loadAll() = LoadAllReturns;

  const factory ReturnsEvent.watchAll() = WatchAllReturns;

  const factory ReturnsEvent.loadById({
    required int id,
  }) = LoadReturnById;

  const factory ReturnsEvent.watchById({
    required int id,
  }) = WatchReturnById;

  const factory ReturnsEvent.loadBySaleId({
    required int saleId,
  }) = LoadReturnsBySaleId;

  const factory ReturnsEvent.watchBySaleId({
    required int saleId,
  }) = WatchReturnsBySaleId;

  const factory ReturnsEvent.loadByStatus({
    required String status,
  }) = LoadReturnsByStatus;

  const factory ReturnsEvent.searchByNumber({
    required String number,
  }) = SearchReturnByNumber;

  // =====================================================
  // CRUD
  // =====================================================

  const factory ReturnsEvent.create({
    required String returnNumber,
    required int saleId,
    int? customerId,
    @Default('partial') String returnType,
    @Default('pending') String refundStatus,
    String? reason,
    String? notes,
    int? createdBy,
  }) = CreateReturnEvent;

  const factory ReturnsEvent.deleteDraft({
    required int returnId,
  }) = DeleteDraftReturnEvent;

  const factory ReturnsEvent.updateNotes({
    required int returnId,
    String? reason,
    String? notes,
  }) = UpdateReturnNotesEvent;

  // =====================================================
  // WORKFLOW
  // =====================================================

  const factory ReturnsEvent.recalculate({
    required int returnId,
  }) = RecalculateReturnEvent;

  const factory ReturnsEvent.confirm({
    required int returnId,
    required int confirmedBy,
  }) = ConfirmReturnEvent;

  const factory ReturnsEvent.cancel({
    required int returnId,
    required int cancelledBy,
  }) = CancelReturnEvent;

  const factory ReturnsEvent.recordRefund({
    required int returnId,
    required double amount,
    required String operationKey,
    required String method,
    required int? shiftId,
    required int expectedRefundedMillimes,
  }) = RecordReturnRefundEvent;

  // =====================================================
  // STATISTICS
  // =====================================================

  const factory ReturnsEvent.loadStatistics() = LoadReturnsStatistics;
  const factory ReturnsEvent.streamAllUpdated({
    required List<ReturnEntity> returns,
  }) = ReturnsStreamAllUpdated;

  const factory ReturnsEvent.streamAllFailed({
    required String message,
  }) = ReturnsStreamAllFailed;

  const factory ReturnsEvent.streamReturnUpdated({
    required ReturnEntity? returnData,
  }) = ReturnsStreamReturnUpdated;

  const factory ReturnsEvent.streamReturnFailed({
    required String message,
  }) = ReturnsStreamReturnFailed;

  // =====================================================
  // INTERNAL
  // =====================================================

  const factory ReturnsEvent.clearMessage() = ClearReturnsMessage;
  const factory ReturnsEvent.draftInvoice(
    String invoice,
    String number,
    String disposition,
  ) = DraftInvoiceRequested;
}
