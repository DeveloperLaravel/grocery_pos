import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/cash_register.dart';
import '../repositories/cash_registers_repository.dart';

@injectable
class WatchRegistersUseCase {
  final CashRegistersRepository repository;

  WatchRegistersUseCase(this.repository);

  Stream<Either<Exception, List<CashRegister>>> call({
    int? storeId,
    int? terminalId,
    bool activeOnly = false,
  }) {
    return repository.watchRegisters(
      storeId: storeId,
      terminalId: terminalId,
      activeOnly: activeOnly,
    );
  }
}
