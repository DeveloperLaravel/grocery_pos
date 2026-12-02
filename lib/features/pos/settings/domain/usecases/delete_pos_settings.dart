
import 'package:injectable/injectable.dart';

import '../repositories/pos_settings_repository.dart';

@lazySingleton
class DeletePosSettings {
  final PosSettingsRepository repository;

  DeletePosSettings(this.repository);

  Future<int> call(int terminalId) {
    return repository.deleteSettings(terminalId);
  }
}
