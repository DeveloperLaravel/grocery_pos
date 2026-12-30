class DeveloperClaims {
  final String fingerprint;
  final int issued, expires;
  final List<String> permissions;
  DeveloperClaims.fromVerified(Map<String, dynamic> values)
    : fingerprint = values['fingerprint'] as String,
      issued = values['issued'] as int,
      expires = values['expires'] as int,
      permissions = List<String>.unmodifiable(
        (values['permissions'] as List).cast<String>(),
      );
}
