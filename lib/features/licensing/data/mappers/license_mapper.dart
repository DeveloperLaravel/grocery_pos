import 'package:drift/drift.dart';

import '../../../../core/database/app_database.dart';
import '../models/license_model.dart';

extension LicenseMapper on LicenseModel {
  LocalLicensesCompanion toCompanion() {
    return LocalLicensesCompanion.insert(
      licenseKey: licenseKey,
      payload: payload,
      signature: signature,
      status: Value(status),
      issuedAt: issuedAt.toUtc(),
      expiresAt: expiresAt.toUtc(),
      maxDevices: Value(maxDevices),
      isOffline: Value(isOffline),
      deviceFingerprint: Value(deviceFingerprint),
      updatedAt: Value(DateTime.now().toUtc()),
    );
  }
}
