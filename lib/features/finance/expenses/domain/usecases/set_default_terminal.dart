import 'package:fpdart/fpdart.dart';

import '../repositories/pos_terminal_repository.dart';

class SetDefaultTerminal {
  final PosTerminalsRepository repository;

  SetDefaultTerminal(this.repository);

  Future<Either<Exception, int>> call({
    required int storeId,
    required int terminalId,
  }) {
    return repository.setDefaultTerminal(
      storeId: storeId,
      terminalId: terminalId,
    );
  }
}