
import 'package:fpdart/fpdart.dart';

import '../entities/cash_register.dart';
import '../repositories/cash_registers_repository.dart';

class UpdateRegisterUseCase {
  final CashRegistersRepository repository;

  UpdateRegisterUseCase(this.repository);

  Future<Either<Exception, bool>> call(CashRegister register) {
    return repository.updateRegister(register);
  }
}
