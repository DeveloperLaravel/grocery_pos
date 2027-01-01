import 'dart:io';
import 'dart:convert';

class Preferences {
  Preferences(Directory dir)
    : file = File.fromUri(dir.uri.resolve('manager-settings.json'));
  final File file;
  ({String config, String vault, bool windows, String seed}) load() {
    if (file.existsSync()) {
      final data = jsonDecode(file.readAsStringSync());
      return (
        seed: data['seed'] as String? ?? '',
        config: data['config'] as String,
        vault: data['vault'] as String,
        windows: data['windows'] as bool,
      );
    }
    return (seed: '', config: '', vault: '', windows: true);
  }

  Future<void> save(
    String config,
    String vault,
    bool windows, {
    String? seed,
  }) async {
    await file.writeAsString(
      jsonEncode({
        'seed': seed ?? load().seed,
        'config': config,
        'windows': windows,
        'vault': vault,
      }),
      flush: true,
    );
  }
}
