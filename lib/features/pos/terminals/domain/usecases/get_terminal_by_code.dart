import 'package:fpdart/fpdart.dart';
import '../entities/pos_terminal.dart';
import '../repositories/pos_terminal_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class GetTerminalByCode {
  final PosTerminalsRepository repository;

  GetTerminalByCode(this.repository);

  Future<Either<Exception, PosTerminal?>> call(String code) {
    return repository.getTerminalByCode(code);
  }
}
