
import 'package:injectable/injectable.dart';

import '../entities/pos_settings.dart';
import '../repositories/pos_settings_repository.dart';

@lazySingleton
class WatchPosSettings {
  final PosSettingsRepository repository;

  WatchPosSettings(this.repository);

  Stream<PosSetting?> call(int terminalId) {
    return repository.watchSettingsByTerminal(terminalId);
  }
}
