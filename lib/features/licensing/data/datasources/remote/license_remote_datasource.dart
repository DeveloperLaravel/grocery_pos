import '../../models/activation_response_model.dart';

abstract interface class LicenseRemoteDataSource {
  Future<ActivationResponseModel> activate(
      String licenseKey, String fingerprint);
  Future<ActivationResponseModel> renew(String licenseKey, String fingerprint);
  Future<void> deactivate(String licenseKey, String fingerprint);
}
