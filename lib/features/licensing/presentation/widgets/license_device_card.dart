import 'package:flutter/material.dart';

class LicenseDeviceCard extends StatelessWidget {
  final String name;
  const LicenseDeviceCard({super.key, required this.name});
  @override
  Widget build(BuildContext context) => Card(
      child: ListTile(leading: const Icon(Icons.devices), title: Text(name)));
}
