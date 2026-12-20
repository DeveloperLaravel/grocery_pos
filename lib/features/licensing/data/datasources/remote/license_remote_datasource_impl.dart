import 'package:injectable/injectable.dart';
import '../../models/activation_response_model.dart';
import 'license_remote_datasource.dart';

@LazySingleton(as: LicenseRemoteDataSource)
class LicenseRemoteDataSourceImpl implements LicenseRemoteDataSource {
  @override Future<ActivationResponseModel> activate(String key, String fingerprint) =>
      throw UnsupportedError('License server is not configured.');
  @override Future<ActivationResponseModel> renew(String key, String fingerprint) =>
      throw UnsupportedError('License server is not configured.');
  @override Future<void> deactivate(String key, String fingerprint) =>
      throw UnsupportedError('License server is not configured.');
}
