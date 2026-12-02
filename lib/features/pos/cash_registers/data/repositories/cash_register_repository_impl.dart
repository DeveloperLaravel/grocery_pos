
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/cash_register.dart';
import '../../domain/repositories/cash_registers_repository.dart';
import '../database/cash_registers_local_data_source.dart';
import '../mappers/cash_register_mapper.dart';

@LazySingleton(as: CashRegistersRepository)
class CashRegistersRepositoryImpl
    implements CashRegistersRepository {
  final CashRegistersLocalDataSource _localDataSource;

  CashRegistersRepositoryImpl(this._localDataSource);

  Exception _exception(Object error) {
    if (error is Exception) return error;
    return Exception(error.toString());
  }

  @override
  Future<Either<Exception, List<CashRegister>>> getAllRegisters({
    int? storeId,
    int? terminalId,
    bool activeOnly = false,
  }) async {
    try {
      final result = await _localDataSource.getAllRegisters(
        storeId: storeId,
        terminalId: terminalId,
        activeOnly: activeOnly,
      );

      return Right(result.map(CashRegisterMapper.toEntity).toList());
    } catch (e) {
      return Left(_exception(e));
    }
  }

  @override
  Stream<Either<Exception, List<CashRegister>>> watchRegisters({
    int? storeId,
    int? terminalId,
    bool activeOnly = false,
  }) async* {
    try {
      await for (final result in _localDataSource.watchRegisters(
        storeId: storeId,
        terminalId: terminalId,
        activeOnly: activeOnly,
      )) {
        yield Right(
          result.map(CashRegisterMapper.toEntity).toList(),
        );
      }
    } catch (e) {
      yield Left(_exception(e));
    }
  }

  @override
  Future<Either<Exception, CashRegister?>> getRegisterById(
    int id,
  ) async {
    try {
      final result = await _localDataSource.getRegisterById(id);

      return Right(
        result == null ? null : CashRegisterMapper.toEntity(result),
      );
    } catch (e) {
      return Left(_exception(e));
    }
  }

  @override
  Future<Either<Exception, int>> createRegister(
    CashRegister register,
  ) async {
    try {
      final result = await _localDataSource.createRegister(
        CashRegisterMapper.fromEntity(register),
      );

      return Right(result);
    } catch (e) {
      return Left(_exception(e));
    }
  }

  @override
  Future<Either<Exception, bool>> updateRegister(
    CashRegister register,
  ) async {
    try {
      if (register.id == null) {
        return Left(Exception('معرف صندوق الكاشير مطلوب.'));
      }

      final result = await _localDataSource.updateRegister(
        CashRegisterMapper.fromEntity(register),
      );

      return Right(result);
    } catch (e) {
      return Left(_exception(e));
    }
  }

  @override
  Future<Either<Exception, bool>> setRegisterActive({
    required int id,
    required bool isActive,
  }) async {
    try {
      final result = await _localDataSource.setRegisterActive(
        id: id,
        isActive: isActive,
      );

      return Right(result);
    } catch (e) {
      return Left(_exception(e));
    }
  }

  @override
  Future<Either<Exception, bool>> setDefaultRegister({
    required int terminalId,
    required int registerId,
  }) async {
    try {
      final result = await _localDataSource.setDefaultRegister(
        terminalId: terminalId,
        registerId: registerId,
      );

      return Right(result);
    } catch (e) {
      return Left(_exception(e));
    }
  }

  @override
  Future<Either<Exception, bool>> deleteRegister(int id) async {
    try {
      final result = await _localDataSource.deleteRegister(id);
      return Right(result);
    } catch (e) {
      return Left(_exception(e));
    }
  }
}
