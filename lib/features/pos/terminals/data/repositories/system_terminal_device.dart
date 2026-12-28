import 'package:grocery_pos/features/pos/terminals/data/repositories/pos_installation.dart';

import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:package_info_plus/package_info_plus.dart';

import 'package:injectable/injectable.dart';

import '../../domain/repositories/terminal_device.dart';

@LazySingleton(as: TerminalDeviceSource)
class SystemTerminalDevice implements TerminalDeviceSource {
  final PosInstallation installation;
  SystemTerminalDevice(this.installation);
  static String androidName(String name, String model, String manufacturer) {
    if (name.trim().isNotEmpty) return name.trim();
    final product = model.trim();
    if (product.toLowerCase().startsWith(manufacturer.trim().toLowerCase())) {
      return product;
    }
    return '${manufacturer.trim()} $product'.trim();
  }

  static String windowsVersion(String product, String version, int build) {
    final label = product.trim().isEmpty ? 'Windows' : product.trim();
    final title = build >= 22000 && label.startsWith('Windows 10')
        ? label.replaceFirst('Windows 10', 'Windows 11')
        : label;
    return [
      title,
      if (version.trim().isNotEmpty) version.trim(),
      '($build)',
    ].join(' ');
  }

  @override
  Future<TerminalDevice> read() async {
    final plugin = DeviceInfoPlugin();
    var name = '', system = '', version = '', id = '';
    try {
      if (Platform.isAndroid) {
        final info = await plugin.androidInfo.timeout(
          const Duration(seconds: 3),
        );
        name = androidName(info.name, info.model, info.manufacturer);
        system = 'Android ${info.version.release}';
      } else if (Platform.isWindows) {
        final info = await plugin.windowsInfo.timeout(
          const Duration(seconds: 3),
        );
        name = info.computerName.trim();
        system = windowsVersion(
          info.productName,
          info.displayVersion,
          info.buildNumber,
        );
      }
    } catch (_) {
      /* Keep the platform fallback and allow manual completion. */
    }
    if (name.isEmpty && Platform.isWindows) {
      try {
        name = Platform.localHostname.trim();
      } catch (_) {}
    }
    if (system.isEmpty) {
      system = Platform.isAndroid
          ? 'Android'
          : Platform.isWindows
          ? 'Windows'
          : Platform.operatingSystem;
    }
    try {
      final app = await PackageInfo.fromPlatform().timeout(
        const Duration(seconds: 3),
      );
      version = [
        app.version,
        if (app.buildNumber.isNotEmpty) app.buildNumber,
      ].join('+');
    } catch (_) {
      /* Version is optional. */
    }
    try {
      id = await installation.installationId();
    } catch (_) {
      /* Never use an unsaved ID. */
    }
    return (id: id, name: name, system: system, version: version);
  }
}
