import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../repositories/pos_terminal_repository.dart';

@lazySingleton
class CreateTerminal {
  final PosTerminalsRepository repository;

  CreateTerminal(this.repository);

  Future<Either<Exception, int>> call({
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
  }) {
    return repository.createTerminal(
      storeId: storeId,
      terminalCode: terminalCode,
      name: name,
      deviceId: deviceId,
      description: description,
      deviceName: deviceName,
      operatingSystem: operatingSystem,
      appVersion: appVersion,
      isActive: isActive,
      isDefault: isDefault,
      createdBy: createdBy,
      notes: notes,
    );
  }
}
