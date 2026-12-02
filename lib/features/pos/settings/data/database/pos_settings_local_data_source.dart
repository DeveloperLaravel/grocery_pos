
import '../../domain/entities/pos_settings.dart';

abstract class PosSettingsLocalDataSource {
  Future<PosSetting?> getSettingsByTerminal(int terminalId);

  Stream<PosSetting?> watchSettingsByTerminal(int terminalId);

  Future<int> saveSettings(PosSetting settings);

  Future<int> updateSettings(PosSetting settings);

  Future<int> deleteSettings(int terminalId);
}
