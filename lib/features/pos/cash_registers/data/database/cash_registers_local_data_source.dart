
import '../models/cash_register_model.dart';

abstract class CashRegistersLocalDataSource {
  Future<List<CashRegisterModel>> getAllRegisters({
    int? storeId,
    int? terminalId,
    bool activeOnly = false,
  });

  Stream<List<CashRegisterModel>> watchRegisters({
    int? storeId,
    int? terminalId,
    bool activeOnly = false,
  });

  Future<CashRegisterModel?> getRegisterById(int id);

  Future<int> createRegister(CashRegisterModel register);

  Future<bool> updateRegister(CashRegisterModel register);

  Future<bool> setRegisterActive({
    required int id,
    required bool isActive,
  });

  Future<bool> setDefaultRegister({
    required int terminalId,
    required int registerId,
  });

  Future<bool> deleteRegister(int id);
}
