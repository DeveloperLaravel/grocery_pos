
import 'package:freezed_annotation/freezed_annotation.dart';

part 'cashier_shift_filter.freezed.dart';

@freezed
abstract class CashierShiftFilter with _$CashierShiftFilter {
  const factory CashierShiftFilter({
    int? registerId,
    int? terminalId,
    int? cashierId,
    String? status,
    DateTime? from,
    DateTime? to,
  }) = _CashierShiftFilter;
}