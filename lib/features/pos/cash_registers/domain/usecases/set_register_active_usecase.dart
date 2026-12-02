
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../repositories/cash_registers_repository.dart';

@injectable
class SetRegisterActiveUseCase {
  final CashRegistersRepository repository;

  SetRegisterActiveUseCase(this.repository);

  Future<Either<Exception, bool>> call({
    required int id,
    required bool isActive,
  }) {
    return repository.setRegisterActive(
      id: id,
      isActive: isActive,
    );
  }
}
