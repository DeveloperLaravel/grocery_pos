
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/cash_register.dart';
import '../repositories/cash_registers_repository.dart';

@injectable
class GetRegisterByIdUseCase {
  final CashRegistersRepository repository;

  GetRegisterByIdUseCase(this.repository);

  Future<Either<Exception, CashRegister?>> call(int id) {
    return repository.getRegisterById(id);
  }
}
