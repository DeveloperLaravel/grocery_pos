import 'dart:convert';

class LicensePublicKey {
  const LicensePublicKey._();

  static bool get configured {
    try {
      return base64Decode(value).length == 32;
    } on FormatException {
      return false;
    }
  }

  static const String value = String.fromEnvironment(
    'LICENSE_PUBLIC_KEY',
    // Local flutter run uses the public client key. Release requires a build define.
    defaultValue: bool.fromEnvironment('dart.vm.product')
        ? ''
        : 'mJV/ElvnA/3PB1PttS99K1QOCJsTeBasQXuO24+MlTQ=',
  );
}
