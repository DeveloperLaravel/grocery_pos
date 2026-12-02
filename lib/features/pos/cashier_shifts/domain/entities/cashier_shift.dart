
import 'package:freezed_annotation/freezed_annotation.dart';

part 'cashier_shift.freezed.dart';

@freezed
abstract class CashierShift with _$CashierShift {
  const factory CashierShift({
    required int id,
    required int registerId,
    required int terminalId,
    required int cashierId,
    required String shiftNumber,
    required String status,

    required DateTime openedAt,
    required double openingCash,
    int? openedBy,

    DateTime? closedAt,
    double? expectedCash,
    double? countedCash,
    double? cashDifference,
    int? closedBy,

    String? openingNote,
    String? closingNote,
    String? cancellationReason,

    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _CashierShift;
}