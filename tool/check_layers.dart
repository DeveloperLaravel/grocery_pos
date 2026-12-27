import 'dart:io';

/// Direct import checks for the customer and sales features.
void main() {
  final forbidden = <String>[];
  var scanned = 0;
  for (final root in [
    'lib/features/sales',
    'lib/features/master_data/customers',
  ]) {
    for (final file in Directory(
      root,
    ).listSync(recursive: true).whereType<File>()) {
      if (!file.path.endsWith('.dart') ||
          file.path.endsWith('.freezed.dart') ||
          file.path.endsWith('.g.dart')) {
        continue;
      }
      final domain = file.path.contains('/domain/');
      final presentation = file.path.contains('/presentation/');
      final data = file.path.contains('/data/');
      if (!domain && !presentation && !data) continue;
      scanned++;
      final pattern = RegExp(r'''(?:import|export)\s+['"]([^'"]+)['"]''');
      for (final match in pattern.allMatches(file.readAsStringSync())) {
        final path = match[1]!;
        final uri = path.startsWith('package:')
            ? Uri.parse(path)
            : file.uri.resolve(path);
        final parts = uri.pathSegments;
        final storage =
            parts.contains('data') ||
            parts.contains('database') ||
            path.startsWith('package:drift/');
        final ui =
            parts.contains('presentation') ||
            path.startsWith('package:flutter/') ||
            path.startsWith('package:flutter_bloc/');
        if ((domain && (ui || storage || parts.contains('di'))) ||
            (presentation && storage) ||
            (data && parts.contains('presentation'))) {
          forbidden.add('${file.path} -> $path');
        }
      }
    }
  }
  if (scanned == 0 || forbidden.isNotEmpty) {
    throw StateError('Layer violations: ${forbidden.join("\n")}');
  }
  // ignore: avoid_print
  print('Checked imports in $scanned files');
}
