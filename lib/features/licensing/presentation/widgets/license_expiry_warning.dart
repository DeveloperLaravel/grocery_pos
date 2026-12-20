import 'package:flutter/material.dart';
class LicenseExpiryWarning extends StatelessWidget { final String message; const LicenseExpiryWarning({super.key, required this.message}); @override Widget build(BuildContext context) => MaterialBanner(content: Text(message), actions: const []); }
