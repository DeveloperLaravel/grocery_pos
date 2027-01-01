import 'dart:io';
import 'package:license_manager/features/developer_licenses/setup.dart';

Future<void> main(List<String> args) async {
  try {
    final setup = DeveloperSetup(
      args[0],
      args.length < 2 || args[1] == '-' ? defaultSeed : args[1],
    );
    if (args.length <= 2) {
      stdout.writeln(await setup.run());
      return;
    }
    final now = DateTime.now();
    final count = int.parse(args[3]);
    if (count < 1 || args.length != 6) throw const FormatException();
    final last = DateTime(now.year, now.month + count + 1, 0);
    final end = args[4].toLowerCase() == 'months'
        ? DateTime(
            last.year,
            last.month,
            now.day.clamp(1, last.day),
            now.hour,
            now.minute,
            now.second,
          )
        : now.add(Duration(days: count));
    stdout.writeln(
      await setup.run(
        fingerprint: args[2],
        expiration: end,
        grants: args[5].split(',').toSet(),
      ),
    );
  } catch (_) {
    stderr.writeln(
      'Check seed, matching public keys, output paths, duration and permissions.',
    );
    exitCode = 1;
  }
}

