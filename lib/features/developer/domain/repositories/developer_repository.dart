import '../entities/developer_license.dart';

abstract interface class DeveloperRepository implements DeveloperActivation {
  Future<DeveloperLicense?> verify();
  Future<PanelInfo> details(DeveloperLicense license);
  Future<String> read(Permission permission);
}

abstract interface class DeveloperActivation {
  Future<DeveloperLicense?> activate(String? imported);
}

abstract interface class DeveloperImportRepository {
  Future<String> fingerprint();
  Future<DeveloperLicense?> selectAndActivate();
}
