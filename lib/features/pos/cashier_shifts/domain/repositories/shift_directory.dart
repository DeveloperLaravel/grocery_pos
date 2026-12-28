typedef ShiftDesk = ({
  int registerId,
  String register,
  int terminalId,
  String terminal,
  int storeId,
  String store,
  bool preferred,
  bool active,
  bool requireCount,
});

abstract interface class ShiftDirectory {
  Future<ShiftFacts> inspect();
}

enum SetupIssue {
  ready,
  noStore,
  noTerminal,
  unregistered,
  disabledTerminal,
  disabledStore,
  missingDrawer,
  wrongStore,
  disabledDrawer,
}

typedef ShiftSetup = ({
  SetupIssue issue,
  int? terminalId,
  String? terminal,
  int? storeId,
  String? store,
});
typedef ShiftSnapshot = ({List<ShiftDesk> desks, ShiftSetup setup});

typedef ShiftFacts = ({
  List<ShiftDesk> desks,
  bool hasStore,
  bool hasTerminal,
  int? terminalId,
  String? terminal,
  bool terminalActive,
  int? storeId,
  String? store,
  bool storeActive,
  bool hasDrawer,
  bool linkedDrawer,
});
