import 'package:injectable/injectable.dart';

import '../../domain/entities/pos_settings.dart';
import '../../domain/repositories/pos_settings_repository.dart';
import '../datasources/pos_settings_local_data_source.dart';

@LazySingleton(as: PosSettingsRepository)
class PosSettingsRepositoryImpl implements PosSettingsRepository {
  final PosSettingsLocalDataSource localDataSource;

  PosSettingsRepositoryImpl({
    required this.localDataSource,
  });

  @override
  Future<PosSetting?> getSettingsByTerminal(int terminalId) {
    return localDataSource.getSettingsByTerminal(terminalId);
  }

  @override
  Stream<PosSetting?> watchSettingsByTerminal(int terminalId) {
    return localDataSource.watchSettingsByTerminal(terminalId);
  }

  @override
  Future<int> saveSettings(PosSetting settings) {
    return localDataSource.saveSettings(settings);
  }

  @override
  Future<int> updateSettings(PosSetting settings) {
    return localDataSource.updateSettings(settings);
  }

  @override
  Future<int> deleteSettings(int terminalId) {
    return localDataSource.deleteSettings(terminalId);
  }
}
