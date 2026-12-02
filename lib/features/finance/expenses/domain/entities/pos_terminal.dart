
import 'package:freezed_annotation/freezed_annotation.dart';

part 'pos_terminal.freezed.dart';

@freezed
abstract class PosTerminal with _$PosTerminal {
  const factory PosTerminal({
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
  }) = _PosTerminal;
}
