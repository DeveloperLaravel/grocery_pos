
abstract class Category {
  const Category();

  int get id;

  String get name;

  String? get description;

  int? get parentId;

  String? get imagePath;

  bool get isActive;

  int get sortOrder;

  DateTime get createdAt;

  DateTime get updatedAt;
}
