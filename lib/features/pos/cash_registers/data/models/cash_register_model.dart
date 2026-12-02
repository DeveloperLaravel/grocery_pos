
import 'package:freezed_annotation/freezed_annotation.dart';

part 'cash_register_model.freezed.dart';

@freezed
abstract class CashRegisterModel with _$CashRegisterModel {
  const factory CashRegisterModel({
    int? id,
    required int terminalId,
    required int storeId,
    required String registerCode,
    required String name,
    String? description,
    String? drawerCode,
    @Default(true) bool isActive,
    @Default(false) bool isDefault,
    int? createdBy,
    int? updatedBy,
    required DateTime createdAt,
    DateTime? updatedAt,
    String? notes,
  }) = _CashRegisterModel;
}
