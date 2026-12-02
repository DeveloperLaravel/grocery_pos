
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../repositories/cash_registers_repository.dart';

@injectable
class SetDefaultRegisterUseCase {
  final CashRegistersRepository repository;

  SetDefaultRegisterUseCase(this.repository);

  Future<Either<Exception, bool>> call({
    required int terminalId,
    required int registerId,
  }) {
    return repository.setDefaultRegister(
      terminalId: terminalId,
      registerId: registerId,
    );
  }
}
