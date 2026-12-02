
import 'package:injectable/injectable.dart';

import '../entities/pos_settings.dart';
import '../repositories/pos_settings_repository.dart';

@lazySingleton
class GetPosSettings {
  final PosSettingsRepository repository;

  GetPosSettings(this.repository);

  Future<PosSetting?> call(int terminalId) {
    return repository.getSettingsByTerminal(terminalId);
  }
}
