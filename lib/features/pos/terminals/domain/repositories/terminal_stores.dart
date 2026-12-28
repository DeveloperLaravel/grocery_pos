typedef TerminalStore = ({int id, String label});

abstract interface class TerminalStores {
  Future<List<TerminalStore>> active();
}
