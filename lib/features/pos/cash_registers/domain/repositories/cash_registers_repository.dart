
import 'package:fpdart/fpdart.dart';

import '../entities/cash_register.dart';

abstract class CashRegistersRepository {
  Future<Either<Exception, List<CashRegister>>> getAllRegisters({
    int? storeId,
    int? terminalId,
    bool activeOnly = false,
  });

  Stream<Either<Exception, List<CashRegister>>> watchRegisters({
    int? storeId,
    int? terminalId,
    bool activeOnly = false,
  });

  Future<Either<Exception, CashRegister?>> getRegisterById(int id);

  Future<Either<Exception, int>> createRegister(
    CashRegister register,
  );

  Future<Either<Exception, bool>> updateRegister(
    CashRegister register,
  );

  Future<Either<Exception, bool>> setRegisterActive({
    required int id,
    required bool isActive,
  });

  Future<Either<Exception, bool>> setDefaultRegister({
    required int terminalId,
    required int registerId,
  });

  Future<Either<Exception, bool>> deleteRegister(int id);
}
