import 'dart:io';
import 'dart:math';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:injectable/injectable.dart';

import '../../domain/repositories/terminal_device.dart';

@LazySingleton(as: TerminalDeviceSource)
class SystemTerminalDevice implements TerminalDeviceSource {
  final SharedPreferences preferences;
  SystemTerminalDevice(this.preferences);
  static const _key = 'pos.installation.id.v1';
  Future<String>? _pending;

  Future<String> installationId() =>
      _pending ??= _id().whenComplete(() => _pending = null);
  Future<String> _id() async {
    final old = preferences.getString(_key);
    if (old != null && old.trim().isNotEmpty) return old;
    final random = Random.secure();
    final id =
        'POS-${List.generate(
          16,
          (_) => random.nextInt(256).toRadixString(16).padLeft(2, '0'),
        ).join()}';
    if (!await preferences.setString(_key, id)) {
      await preferences.reload();
      throw StateError('تعذر حفظ معرف التثبيت');
    }
    return id;
  }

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
      id = await installationId();
    } catch (_) {
      /* Never use an unsaved ID. */
    }
    return (id: id, name: name, system: system, version: version);
  }
}
