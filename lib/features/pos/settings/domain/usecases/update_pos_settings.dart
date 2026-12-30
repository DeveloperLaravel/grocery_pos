import 'prepare_pos_settings.dart';
import 'package:injectable/injectable.dart';

import '../entities/pos_settings.dart';
import '../repositories/pos_settings_repository.dart';

@lazySingleton
class UpdatePosSettings {
  final PosSettingsRepository repository;

  UpdatePosSettings(this.repository);

  Future<int> call(PosSetting settings) {
    final error = PreparePosSettings.validate(settings);
    if (error != null) {
      return Future<int>.error(ArgumentError(error));
    }
    return repository.updateSettings(settings);
  }
}
