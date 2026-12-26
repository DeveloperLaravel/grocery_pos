import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/database/app_database.dart';
import '../../../../../core/database/daos/pos/pos_terminals_dao.dart';
import '../mappers/pos_terminal_mapper.dart';
import '../models/pos_terminal_model.dart';
import 'pos_terminals_local_data_source.dart';

@LazySingleton(as: PosTerminalsLocalDataSource)
class PosTerminalsLocalDataSourceImpl implements PosTerminalsLocalDataSource {
  final PosTerminalsDao _dao;

  PosTerminalsLocalDataSourceImpl(this._dao);

  // =====================================================
  // Get All Terminals
  // =====================================================

  @override
  Future<List<PosTerminalModel>> getAllTerminals({
    int? storeId,
    bool activeOnly = false,
  }) async {
    final result = await _dao.getAllTerminals(
      storeId: storeId,
      activeOnly: activeOnly,
    );
    return result.map(PosTerminalMapper.fromDb).toList();
  }

  // =====================================================
  // Watch All Terminals
  // =====================================================

  @override
  Stream<List<PosTerminalModel>> watchAllTerminals({
    int? storeId,
    bool activeOnly = false,
  }) {
    return _dao
        .watchAllTerminals(
          storeId: storeId,
          activeOnly: activeOnly,
        )
        .map(
          (terminals) => terminals.map(PosTerminalMapper.fromDb).toList(),
        );
  }

  // =====================================================
  // Get Terminal By ID
  // =====================================================

  @override
  Future<PosTerminalModel?> getTerminalById(int id) async {
    final result = await _dao.getTerminalById(id);
    return result == null ? null : PosTerminalMapper.fromDb(result);
  }

  // =====================================================
  // Get Terminal By Code
  // =====================================================

  @override
  Future<PosTerminalModel?> getTerminalByCode(String code) async {
    final result = await _dao.getTerminalByCode(code);
    return result == null ? null : PosTerminalMapper.fromDb(result);
  }

  // =====================================================
  // Get Terminal By Device ID
  // =====================================================

  @override
  Future<PosTerminalModel?> getTerminalByDeviceId(String deviceId) async {
    final result = await _dao.getTerminalByDeviceId(deviceId);
    return result == null ? null : PosTerminalMapper.fromDb(result);
  }

  // =====================================================
  // Create Terminal
  // =====================================================

  @override
  Future<int> createTerminal({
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
    final id = await _dao.insertTerminal(
      PosTerminalsCompanion.insert(
        storeId: storeId,
        terminalCode: terminalCode,
        name: name,
        deviceId: Value(deviceId),
        description: Value(description),
        deviceName: Value(deviceName),
        operatingSystem: Value(operatingSystem),
        appVersion: Value(appVersion),
        isActive: Value(isActive),
        isDefault: Value(isDefault),
        createdBy: Value(createdBy),
        notes: Value(notes),
      ),
    );

    if (isDefault) {
      await _dao.setDefaultTerminal(
        storeId: storeId,
        terminalId: id,
      );
    }

    return id;
  }

  // =====================================================
  // Update Terminal
  // =====================================================

  @override
  Future<bool> updateTerminal(PosTerminalModel terminal) {
    return _dao.updateTerminal(
      PosTerminalMapper.toDb(terminal),
    );
  }

  // =====================================================
  // Set Terminal Active
  // =====================================================

  @override
  Future<int> setTerminalActive({
    required int id,
    required bool isActive,
  }) {
    return _dao.setTerminalActive(
      id,
      isActive: isActive,
    );
  }

  // =====================================================
  // Set Default Terminal
  // =====================================================

  @override
  Future<int> setDefaultTerminal({
    required int storeId,
    required int terminalId,
  }) {
    return _dao.setDefaultTerminal(
      storeId: storeId,
      terminalId: terminalId,
    );
  }

  // =====================================================
  // Delete Terminal
  // =====================================================

  @override
  Future<int> deleteTerminal(int id) {
    return _dao.deleteTerminal(id);
  }
}
