
import 'package:freezed_annotation/freezed_annotation.dart';

part 'pos_terminal_model.freezed.dart';

@freezed
abstract class PosTerminalModel with _$PosTerminalModel {
  const factory PosTerminalModel({
    required int id,
    required int storeId,
    required String terminalCode,
    required String name,
    String? deviceId,
    String? description,
    String? deviceName,
    String? operatingSystem,
    String? appVersion,
    @Default(true) bool isActive,
    @Default(false) bool isDefault,
    int? createdBy,
    int? updatedBy,
    required DateTime createdAt,
    DateTime? updatedAt,
    String? notes,
  }) = _PosTerminalModel;
}
