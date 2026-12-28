import 'package:injectable/injectable.dart';

import '../../../../../core/database/app_database.dart';
import '../../domain/entities/pos_settings.dart';
import '../mappers/pos_settings_mapper.dart';
import 'pos_settings_local_data_source.dart';

@LazySingleton(as: PosSettingsLocalDataSource)
class PosSettingsLocalDataSourceImpl implements PosSettingsLocalDataSource {
  final AppDatabase database;
  final PosSettingsMapper mapper;

  PosSettingsLocalDataSourceImpl({
    required this.database,
    required this.mapper,
  });

  @override
  Future<PosSetting?> getSettingsByTerminal(int terminalId) async {
    final result =
        await database.posSettingsDao.getSettingsByTerminal(terminalId);

    return result == null ? null : mapper.fromDbToEntity(result);
  }

  @override
  Stream<PosSetting?> watchSettingsByTerminal(int terminalId) {
    return database.posSettingsDao
        .watchSettingsByTerminal(terminalId)
        .map((result) {
      if (result == null) return null;

      return mapper.fromDbToEntity(result);
    });
  }

  @override
  Future<int> saveSettings(PosSetting settings) {
    final companion = mapper.toCompanion(settings);

    return database.posSettingsDao.saveSettings(companion);
  }

  @override
  Future<int> updateSettings(PosSetting settings) {
    return database.posSettingsDao.updateSettings(
      mapper.toUpdateCompanion(settings),
      settings.id,
    );
  }

  @override
  Future<int> deleteSettings(int terminalId) {
    return database.posSettingsDao.deleteSettings(terminalId);
  }
}
