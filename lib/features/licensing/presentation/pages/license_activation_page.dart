import 'package:flutter/material.dart';

import 'offline_activation_page.dart';

class LicenseActivationPage extends StatelessWidget {
  const LicenseActivationPage({super.key});

  @override
  Widget build(BuildContext context) => const OfflineActivationPage();
}

class LicenseExpiredPage extends StatelessWidget {
  const LicenseExpiredPage({super.key});
  @override
  Widget build(BuildContext context) =>
      const OfflineActivationPage(expired: true);
}
