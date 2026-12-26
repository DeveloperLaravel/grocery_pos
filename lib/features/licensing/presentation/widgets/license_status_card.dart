import 'package:flutter/material.dart';

class LicenseStatusCard extends StatelessWidget {
  final String status;
  const LicenseStatusCard({super.key, required this.status});
  @override
  Widget build(BuildContext context) => Card(
      child:
          ListTile(title: const Text('حالة الترخيص'), subtitle: Text(status)));
}
