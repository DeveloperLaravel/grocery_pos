import 'package:fpdart/fpdart.dart';
import '../entities/pos_terminal.dart';
import '../repositories/pos_terminal_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class GetTerminalById {
  final PosTerminalsRepository repository;

  GetTerminalById(this.repository);

  Future<Either<Exception, PosTerminal?>> call(int id) {
    return repository.getTerminalById(id);
  }
}
