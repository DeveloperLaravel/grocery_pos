abstract class Brand {
  const Brand();

  int get id;

  String get name;

  String? get description;

  String? get imagePath;

  bool get isActive;

  DateTime get createdAt;

  DateTime get updatedAt;
}

final class BrandDraft implements Brand {
  @override
  final int id;
  @override
  final String name;
  @override
  final String? description;
  @override
  final String? imagePath;
  @override
  final bool isActive;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;

  const BrandDraft({
    required this.id,
    required this.name,
    this.description,
    this.imagePath,
    this.isActive = true,
    required this.createdAt,
    required this.updatedAt,
  });
}
