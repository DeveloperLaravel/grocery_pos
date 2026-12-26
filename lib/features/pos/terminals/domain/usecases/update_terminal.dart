import 'package:fpdart/fpdart.dart';
import '../entities/pos_terminal.dart';
import '../repositories/pos_terminal_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class UpdateTerminal {
  final PosTerminalsRepository repository;

  UpdateTerminal(this.repository);

  Future<Either<Exception, bool>> call(PosTerminal terminal) {
    return repository.updateTerminal(terminal);
  }
}
