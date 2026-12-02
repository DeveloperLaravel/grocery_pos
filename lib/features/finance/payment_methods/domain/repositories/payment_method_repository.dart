
import 'package:fpdart/fpdart.dart';

import '../entities/pos_terminal.dart';


abstract class PosTerminalsRepository {
  Future<Either<Exception, List<PosTerminal>>> getAllTerminals({
    int? storeId,
    bool activeOnly = false,
  });

  Stream<Either<Exception, List<PosTerminal>>> watchAllTerminals({
    int? storeId,
    bool activeOnly = false,
  });

  Future<Either<Exception, PosTerminal?>> getTerminalById(int id);

  Future<Either<Exception, PosTerminal?>> getTerminalByCode(
    String code,
  );

  Future<Either<Exception, PosTerminal?>> getTerminalByDeviceId(
    String deviceId,
  );

  Future<Either<Exception, int>> createTerminal({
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

  Future<Either<Exception, bool>> updateTerminal(
    PosTerminal terminal,
  );

  Future<Either<Exception, int>> setTerminalActive({
    required int id,
    required bool isActive,
  });

  Future<Either<Exception, int>> setDefaultTerminal({
    required int storeId,
    required int terminalId,
  });

  Future<Either<Exception, int>> deleteTerminal(int id);
}
