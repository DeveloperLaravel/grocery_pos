
import '../models/pos_terminal_model.dart';

abstract class PosTerminalsLocalDataSource {
  Future<List<PosTerminalModel>> getAllTerminals({
    int? storeId,
    bool activeOnly = false,
  });

  Stream<List<PosTerminalModel>> watchAllTerminals({
    int? storeId,
    bool activeOnly = false,
  });

  Future<PosTerminalModel?> getTerminalById(int id);

  Future<PosTerminalModel?> getTerminalByCode(String code);

  Future<PosTerminalModel?> getTerminalByDeviceId(String deviceId);

  Future<int> createTerminal({
    required int storeId,
    required String terminalCode,
    required String name,
    String? deviceId,
    String? description,
    String? deviceName,
    String? operatingSystem,
    String? appVersion,
    bool isActive = true,
    bool isDefault = false,
    int? createdBy,
    String? notes,
  });

  Future<bool> updateTerminal(PosTerminalModel terminal);

  Future<int> setTerminalActive({
    required int id,
    required bool isActive,
  });

  Future<int> setDefaultTerminal({
    required int storeId,
    required int terminalId,
  });

  Future<int> deleteTerminal(int id);
}
