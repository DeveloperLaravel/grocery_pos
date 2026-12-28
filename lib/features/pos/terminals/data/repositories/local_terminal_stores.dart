import 'package:injectable/injectable.dart';

import '../../domain/repositories/terminal_stores.dart';
import '../datasources/terminal_store_source.dart';

@LazySingleton(as: TerminalStores)
class LocalTerminalStores implements TerminalStores {
  final TerminalStoreSource source;
  LocalTerminalStores(this.source);
  @override
  Future<List<TerminalStore>> active() async => [
    for (final row in await source.active())
      (id: row.id, label: '${row.name} · ${row.storeCode ?? row.id}'),
  ];
}
