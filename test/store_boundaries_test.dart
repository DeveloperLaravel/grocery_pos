import 'dart:io';
import 'package:flutter_test/flutter_test.dart';

void main() {
  for (final feature in ['sales', 'returns', 'master_data/customers']) {
    test('Layer boundaries in $feature', () {
      final root = 'lib/features/$feature';
      for (final path in [
        'data/datasources',
        'data/models',
        'data/mappers',
        'data/repositories',
        'domain/entities',
        'domain/repositories',
        'domain/usecases',
        'presentation/bloc',
        'presentation/pages',
        'presentation/widgets',
      ]) {
        expect(Directory('$root/$path').existsSync(), isTrue, reason: path);
      }
      final directive = RegExp(
        r'''^\s*(?:import|export)\s+['"]([^'"]+)['"]''',
        multiLine: true,
      );
      for (final file in Directory(
        root,
      ).listSync(recursive: true).whereType<File>()) {
        if (!file.path.endsWith('.dart')) continue;
        final path = file.path.replaceAll('\\', '/');
        final isDomain = path.contains('/$feature/domain/');
        final isUi = path.contains('/$feature/presentation/');
        for (final match in directive.allMatches(file.readAsStringSync())) {
          final raw = match.group(1)!;
          final target = raw.startsWith('package:')
              ? raw
              : Uri.parse(
                  '/${path.split('lib/features/').last}',
                ).resolve(raw).path;
          final db =
              target.contains('/database/') ||
              target.startsWith('package:drift/') ||
              target.startsWith('package:sqflite/');
          final data = target.contains('/data/');
          final ui = target.contains('/presentation/');
          final invalid =
              (isUi && (db || data)) ||
              (isDomain &&
                  (db ||
                      data ||
                      ui ||
                      target.startsWith('package:flutter/'))) ||
              (!isUi && !isDomain && ui);
          expect(invalid, isFalse, reason: '$path -> $raw');
        }
      }
    });
  }
}
