
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../repositories/cash_registers_repository.dart';

@injectable
class DeleteRegisterUseCase {
  final CashRegistersRepository repository;

  DeleteRegisterUseCase(this.repository);

  Future<Either<Exception, bool>> call(int id) {
    return repository.deleteRegister(id);
  }
}
