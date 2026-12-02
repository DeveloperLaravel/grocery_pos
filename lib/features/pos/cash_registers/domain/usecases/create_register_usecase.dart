
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/cash_register.dart';
import '../repositories/cash_registers_repository.dart';

@injectable
class CreateRegisterUseCase {
  final CashRegistersRepository repository;

  CreateRegisterUseCase(this.repository);

  Future<Either<Exception, int>> call(CashRegister register) {
    return repository.createRegister(register);
  }
}
