class CountStore {
  final int id;
  final String name;
  final String? code;
  final bool isMain;

  const CountStore({
    required this.id,
    required this.name,
    required this.code,
    required this.isMain,
  });

  String get label {
    final key = code?.trim();
    return key == null || key.isEmpty ? name : '$name  ($key)';
  }
}
