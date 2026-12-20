class LicensePublicKey {
  const LicensePublicKey._();

  static const String value = String.fromEnvironment(
    'LICENSE_PUBLIC_KEY',
    defaultValue: '',
  );
}