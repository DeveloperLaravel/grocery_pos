
import 'package:injectable/injectable.dart';

import '../entities/pos_settings.dart';
import '../repositories/pos_settings_repository.dart';

@lazySingleton
class SavePosSettings {
  final PosSettingsRepository repository;

  SavePosSettings(this.repository);

  Future<int> call(PosSetting settings) {
    return repository.saveSettings(settings);
  }
}
