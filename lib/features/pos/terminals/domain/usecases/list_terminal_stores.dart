import 'package:injectable/injectable.dart';

import '../repositories/terminal_stores.dart';

@lazySingleton
class ListTerminalStores {
  final TerminalStores stores;
  ListTerminalStores(this.stores);
  Future<List<TerminalStore>> call() => stores.active();
}
