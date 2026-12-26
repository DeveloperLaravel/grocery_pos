import 'dart:convert';
import 'package:injectable/injectable.dart';
import '../../../../core/licensing/claims/license_claims.dart';
import '../entities/license_entity.dart';
import 'activate_offline_license.dart';

@injectable
class ImportLicenseFile {
  final ActivateOfflineLicense activate;
  ImportLicenseFile(this.activate);

  Future<LicenseEntity> call(List<int> bytes) async {
    if (bytes.length > 262144) throw const FormatException();
    final data = jsonDecode(utf8.decode(bytes)) as Map<String, dynamic>;
    final payload = data['payload'] as String;
    final claims = LicenseClaims.fromPayload(payload);
    return activate(LicenseEntity(
      licenseKey: data['licenseKey'] as String,
      payload: payload,
      signature: data['signature'] as String,
      status: 'pending',
      issuedAt: claims.issuedAt,
      expiresAt: claims.expiresAt,
      maxDevices: claims.maxDevices,
      isOffline: true,
    ));
  }
}
