import 'package:fpdart/fpdart.dart';

import '../repositories/pos_terminal_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class SetTerminalActive {
  final PosTerminalsRepository repository;

  SetTerminalActive(this.repository);

  Future<Either<Exception, int>> call({
    required int id,
    required bool isActive,
  }) {
    return repository.setTerminalActive(
      id: id,
      isActive: isActive,
    );
  }
}
