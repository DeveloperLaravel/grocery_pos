typedef TerminalDevice = ({
  String id,
  String name,
  String system,
  String version,
});

abstract interface class TerminalDeviceSource {
  Future<TerminalDevice> read();
}
