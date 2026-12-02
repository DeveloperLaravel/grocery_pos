
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/pos_terminal.dart';

import '../../domain/repositories/pos_terminal_repository.dart';
import '../database/pos_terminals_local_data_source.dart';
import '../mappers/pos_terminal_mapper.dart';

@LazySingleton(as: PosTerminalsRepository)
class PosTerminalsRepositoryImpl
    implements PosTerminalsRepository {
  final PosTerminalsLocalDataSource _localDataSource;

  PosTerminalsRepositoryImpl(this._localDataSource);

  // =====================================================
  // Get All
  // =====================================================

  @override
  Future<Either<Exception, List<PosTerminal>>> getAllTerminals({
    int? storeId,
    bool activeOnly = false,
  }) async {
    try {
      final result = await _localDataSource.getAllTerminals(
        storeId: storeId,
        activeOnly: activeOnly,
      );

      final terminals = result
          .map(PosTerminalMapper.toEntity)
          .toList();

      return Right(terminals);
    } catch (e) {
      return Left(_toException(e));
    }
  }

  // =====================================================
  // Watch All
  // =====================================================

  @override
  Stream<Either<Exception, List<PosTerminal>>> watchAllTerminals({
    int? storeId,
    bool activeOnly = false,
  }) async* {
    try {
      await for (final result
          in _localDataSource.watchAllTerminals(
        storeId: storeId,
        activeOnly: activeOnly,
      )) {
        final terminals = result
            .map(PosTerminalMapper.toEntity)
            .toList();

        yield Right(terminals);
      }
    } catch (e) {
      yield Left(_toException(e));
    }
  }

  // =====================================================
  // Get By ID
  // =====================================================

  @override
  Future<Either<Exception, PosTerminal?>> getTerminalById(
    int id,
  ) async {
    try {
      final result = await _localDataSource.getTerminalById(id);

      if (result == null) {
        return const Right(null);
      }

      return Right(
        PosTerminalMapper.toEntity(result),
      );
    } catch (e) {
      return Left(_toException(e));
    }
  }

  // =====================================================
  // Get By Code
  // =====================================================

  @override
  Future<Either<Exception, PosTerminal?>> getTerminalByCode(
    String code,
  ) async {
    try {
      final result = await _localDataSource.getTerminalByCode(code);

      if (result == null) {
        return const Right(null);
      }

      return Right(
        PosTerminalMapper.toEntity(result),
      );
    } catch (e) {
      return Left(_toException(e));
    }
  }

  // =====================================================
  // Get By Device ID
  // =====================================================

  @override
  Future<Either<Exception, PosTerminal?>> getTerminalByDeviceId(
    String deviceId,
  ) async {
    try {
      final result =
          await _localDataSource.getTerminalByDeviceId(deviceId);

      if (result == null) {
        return const Right(null);
      }

      return Right(
        PosTerminalMapper.toEntity(result),
      );
    } catch (e) {
      return Left(_toException(e));
    }
  }

  // =====================================================
  // Create
  // =====================================================

  @override
  Future<Either<Exception, int>> createTerminal({
    required int storeId,
    required String terminalCode,
    required String name,
    String? deviceId,
    String? description,
    String? deviceName,
    String? operatingSystem,
    String? appVersion,
    bool isActive = true,
    bool isDefault = false,
    int? createdBy,
    String? notes,
  }) async {
    try {
      final id = await _localDataSource.createTerminal(
        storeId: storeId,
        terminalCode: terminalCode,
        name: name,
        deviceId: deviceId,
        description: description,
        deviceName: deviceName,
        operatingSystem: operatingSystem,
        appVersion: appVersion,
        isActive: isActive,
        isDefault: isDefault,
        createdBy: createdBy,
        notes: notes,
      );

      return Right(id);
    } catch (e) {
      return Left(_toException(e));
    }
  }

  // =====================================================
  // Update
  // =====================================================

  @override
  Future<Either<Exception, bool>> updateTerminal(
    PosTerminal terminal,
  ) async {
    try {
      final model = PosTerminalMapper.fromEntity(terminal);

      final result = await _localDataSource.updateTerminal(model);

      return Right(result);
    } catch (e) {
      return Left(_toException(e));
    }
  }

  // =====================================================
  // Set Active
  // =====================================================

  @override
  Future<Either<Exception, int>> setTerminalActive({
    required int id,
    required bool isActive,
  }) async {
    try {
      final result = await _localDataSource.setTerminalActive(
        id: id,
        isActive: isActive,
      );

      return Right(result);
    } catch (e) {
      return Left(_toException(e));
    }
  }

  // =====================================================
  // Set Default
  // =====================================================

  @override
  Future<Either<Exception, int>> setDefaultTerminal({
    required int storeId,
    required int terminalId,
  }) async {
    try {
      final result = await _localDataSource.setDefaultTerminal(
        storeId: storeId,
        terminalId: terminalId,
      );

      return Right(result);
    } catch (e) {
      return Left(_toException(e));
    }
  }

  // =====================================================
  // Delete
  // =====================================================

  @override
  Future<Either<Exception, int>> deleteTerminal(int id) async {
    try {
      final result = await _localDataSource.deleteTerminal(id);

      return Right(result);
    } catch (e) {
      return Left(_toException(e));
    }
  }

  // =====================================================
  // Exception Handler
  // =====================================================

  Exception _toException(Object error) {
    if (error is Exception) return error;

    return Exception(error.toString());
  }
}
