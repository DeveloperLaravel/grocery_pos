import '../../domain/entities/developer_license.dart';
import '../models/developer_claims.dart';

extension DeveloperMapper on DeveloperClaims {
  DeveloperLicense toDomain() => (
    fingerprint: fingerprint,
    issued: DateTime.fromMillisecondsSinceEpoch(issued),
    expires: DateTime.fromMillisecondsSinceEpoch(expires),
    permissions: Set<Permission>.unmodifiable(
      permissions.map(Permission.values.byName),
    ),
  );
}
