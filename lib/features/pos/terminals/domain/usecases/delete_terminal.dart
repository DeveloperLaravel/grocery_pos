import 'package:fpdart/fpdart.dart';
import '../repositories/pos_terminal_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class DeleteTerminal {
  final PosTerminalsRepository repository;

  DeleteTerminal(this.repository);

  Future<Either<Exception, int>> call(int id) {
    return repository.deleteTerminal(id);
  }
}
