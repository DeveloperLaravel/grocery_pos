
import 'package:injectable/injectable.dart';

import '../../../../../core/database/daos/pos/cash_registers_dao.dart';
import '../mappers/cash_register_mapper.dart';
import '../models/cash_register_model.dart';
import 'cash_registers_local_data_source.dart';

@LazySingleton(as: CashRegistersLocalDataSource)
class CashRegistersLocalDataSourceImpl
    implements CashRegistersLocalDataSource {
  final CashRegistersDao _dao;

  CashRegistersLocalDataSourceImpl(this._dao);

  @override
  Future<List<CashRegisterModel>> getAllRegisters({
    int? storeId,
    int? terminalId,
    bool activeOnly = false,
  }) async {
    final result = await _dao.getAllRegisters(
      storeId: storeId,
      terminalId: terminalId,
      activeOnly: activeOnly,
    );

    return result.map(CashRegisterMapper.fromDb).toList();
  }

  @override
  Stream<List<CashRegisterModel>> watchRegisters({
    int? storeId,
    int? terminalId,
    bool activeOnly = false,
  }) {
    return _dao
        .watchRegisters(
          storeId: storeId,
          terminalId: terminalId,
          activeOnly: activeOnly,
        )
        .map(
          (rows) => rows.map(CashRegisterMapper.fromDb).toList(),
        );
  }

  @override
  Future<CashRegisterModel?> getRegisterById(int id) async {
    final result = await _dao.getRegisterById(id);

    if (result == null) return null;

    return CashRegisterMapper.fromDb(result);
  }

  @override
  Future<int> createRegister(CashRegisterModel register) {
    return _dao.insertRegister(
      CashRegisterMapper.toCompanion(register),
    );
  }

  @override
  Future<bool> updateRegister(CashRegisterModel register) async {
    if (register.id == null) {
      throw ArgumentError('معرف صندوق الكاشير مطلوب للتحديث.');
    }

    return _dao.updateRegister(
      CashRegisterMapper.toDb(register),
    );
  }

  @override
  Future<bool> setRegisterActive({
    required int id,
    required bool isActive,
  }) async {
    final result = await _dao.setRegisterActive(
      id,
      isActive: isActive,
    );

    return result > 0;
  }

  @override
  Future<bool> setDefaultRegister({
    required int terminalId,
    required int registerId,
  }) async {
    final result = await _dao.setDefaultRegister(
      terminalId: terminalId,
      registerId: registerId,
    );

    return result > 0;
  }

  @override
  Future<bool> deleteRegister(int id) async {
    final result = await _dao.deleteRegister(id);
    return result > 0;
  }
}
