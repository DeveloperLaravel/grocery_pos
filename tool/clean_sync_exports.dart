import 'dart:io';

// Run from the app root. Default mode is read-only.
void main(List<String> args) {
  if (!File('pubspec.yaml').existsSync() ||
      !Directory('lib/features/system/synchronization').existsSync()) {
    throw StateError('Run from the grocery_pos project root.');
  }
  final apply = args.length == 1 && args.first == '--apply';
  if (args.isNotEmpty && !apply) {
    throw ArgumentError('Expected --apply or no arguments');
  }
  final lib = Directory('lib').absolute.uri;
  final used = <String>{};
  final paths = RegExp(r"""['"]([^'"\r\n]+\.dart)['"]""");
  for (final f
      in Directory.current
          .listSync(recursive: true, followLinks: false)
          .whereType<File>()) {
    if (!f.path.endsWith('.dart')) {
      continue;
    }
    final body = f.readAsStringSync();
    for (final m in paths.allMatches(body)) {
      final value = m[1]!;
      const prefix = 'package:grocery_pos/';
      if (value.startsWith('package:') && !value.startsWith(prefix)) {
        continue;
      }
      final resolved = value.startsWith(prefix)
          ? lib.resolve(value.substring(prefix.length))
          : f.absolute.uri.resolve(value);
      used.add(resolved.normalizePath().toString().toLowerCase());
    }
  }
  const aliases = <String, String>{
    'domain/entities/device_registration.dart':
        'features/system/device_registrations/domain/entities/device_registration.dart',
    'domain/entities/number_sequence.dart':
        'features/system/number_sequences/domain/entities/number_sequence.dart',
    'domain/entities/sync_queue.dart':
        'features/system/sync_queue/domain/entities/sync_queue.dart',
    'domain/entities/sync_log.dart':
        'features/system/sync_logs/domain/entities/sync_log.dart',
    'domain/entities/audit_log.dart':
        'features/system/audit_logs/domain/entities/audit_log.dart',
    'domain/usecases/sync_logs_usecases.dart':
        'features/system/sync_logs/domain/usecases/sync_logs_usecases.dart',
    'domain/usecases/number_sequences_usecases.dart':
        'features/system/number_sequences/domain/usecases/number_sequences_usecases.dart',
    'domain/usecases/audit_logs_usecases.dart':
        'features/system/audit_logs/domain/usecases/audit_logs_usecases.dart',
    'domain/usecases/device_registrations_usecases.dart':
        'features/system/device_registrations/domain/usecases/device_registrations_usecases.dart',
    'data/models/audit_log_model.dart':
        'features/system/audit_logs/data/models/audit_log_model.dart',
    'data/models/sync_logs_model.dart':
        'features/system/sync_logs/data/models/sync_log_model.dart',
    'data/models/device_registration_model.dart':
        'features/system/device_registrations/data/models/device_registration_model.dart',
    'data/models/sync_queue_model.dart':
        'features/system/sync_queue/data/models/sync_queue_model.dart',
    'data/models/number_sequence_model.dart':
        'features/system/number_sequences/data/models/number_sequence_model.dart',
    'data/mappers/device_registration_mapper.dart':
        'features/system/device_registrations/data/mappers/device_registration_mapper.dart',
    'data/mappers/number_sequence_mapper.dart':
        'features/system/number_sequences/data/mappers/number_sequence_mapper.dart',
    'data/mappers/sync_logs_mapper.dart':
        'features/system/sync_logs/data/mappers/sync_logs_mapper.dart',
    'data/mappers/sync_queue_mapper.dart':
        'features/system/sync_queue/data/mappers/sync_queue_mapper.dart',
    'data/mappers/audit_log_mapper.dart':
        'features/system/audit_logs/data/mappers/audit_log_mapper.dart',
    'data/datasources/number_sequences_local_datasource.dart':
        'features/system/number_sequences/data/datasources/number_sequences_local_datasource.dart',
    'data/datasources/audit_logs_local_datasource.dart':
        'features/system/audit_logs/data/datasources/audit_logs_local_datasource.dart',
    'data/datasources/device_registrations_local_datasource.dart':
        'features/system/device_registrations/data/datasources/device_registrations_local_datasource.dart',
    'data/datasources/sync_logs_local_datasource.dart':
        'features/system/sync_logs/data/datasources/sync_logs_local_datasource.dart',
  };
  final backup = Directory(
    '.sync-backup-${DateTime.now().millisecondsSinceEpoch}',
  );
  for (final entry in aliases.entries) {
    final source = File('lib/features/system/synchronization/${entry.key}');
    final target = File('lib/${entry.value}');
    if (!source.existsSync() ||
        !target.existsSync() ||
        used.contains(
          source.absolute.uri.normalizePath().toString().toLowerCase(),
        )) {
      continue;
    }
    final expected = "export 'package:grocery_pos/${entry.value}';";
    if (source.readAsStringSync().trim() != expected) {
      continue;
    }
    stdout.writeln('${apply ? "Moving" : "Candidate"} ${source.path}');
    if (apply) {
      final copy = File('${backup.path}/${source.path}.bak');
      copy.parent.createSync(recursive: true);
      if (copy.existsSync()) {
        throw StateError('Backup collision');
      }
      source.renameSync(copy.path);
    }
  }
  if (backup.existsSync()) {
    stdout.writeln('Backup: ${backup.path}');
  }
}
