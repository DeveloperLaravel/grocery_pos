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
  Future<List<ShiftDesk>> read();
}
