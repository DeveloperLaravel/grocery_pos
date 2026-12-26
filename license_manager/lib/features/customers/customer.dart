String customerIdentity(String customer, String shop) {
  String normalize(String s) =>
      s.trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ');
  final name = normalize(customer);
  return '${name.length}:$name${normalize(shop)}';
}
