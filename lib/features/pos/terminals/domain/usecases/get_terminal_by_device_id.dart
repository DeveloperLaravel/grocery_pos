import 'package:fpdart/fpdart.dart';
import '../entities/pos_terminal.dart';
import '../repositories/pos_terminal_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class GetTerminalByDeviceId {
  final PosTerminalsRepository repository;

  GetTerminalByDeviceId(this.repository);

  Future<Either<Exception, PosTerminal?>> call(String deviceId) {
    return repository.getTerminalByDeviceId(deviceId);
  }
}
