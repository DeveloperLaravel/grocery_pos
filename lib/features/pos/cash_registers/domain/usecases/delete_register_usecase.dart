
import 'package:fpdart/fpdart.dart';

import '../repositories/cash_registers_repository.dart';

class DeleteRegisterUseCase {
  final CashRegistersRepository repository;

  DeleteRegisterUseCase(this.repository);

  Future<Either<Exception, bool>> call(int id) {
    return repository.deleteRegister(id);
  }
}
