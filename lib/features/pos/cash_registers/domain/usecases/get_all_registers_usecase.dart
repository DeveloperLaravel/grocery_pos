
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/cash_register.dart';
import '../repositories/cash_registers_repository.dart';

@injectable
class GetAllRegistersUseCase {
  final CashRegistersRepository repository;

  GetAllRegistersUseCase(this.repository);

  Future<Either<Exception, List<CashRegister>>> call({
    int? storeId,
    int? terminalId,
    bool activeOnly = false,
  }) {
    return repository.getAllRegisters(
      storeId: storeId,
      terminalId: terminalId,
      activeOnly: activeOnly,
    );
  }
}
