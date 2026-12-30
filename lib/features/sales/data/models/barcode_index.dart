/// A conflicting code must never silently select a different unit.
final class BarcodeIndex {
  final _keys = <String, int>{};
  final _ambiguous = <String>{};
  void include(String raw, int key) {
    final code = raw.trim();
    if (code.isEmpty || _ambiguous.contains(code)) return;
    if (_keys.containsKey(code) && _keys[code] != key) {
      _keys.remove(code);
      _ambiguous.add(code);
    } else {
      _keys[code] = key;
    }
  }

  Map<String, int> get snapshot => Map.unmodifiable(_keys);
}
