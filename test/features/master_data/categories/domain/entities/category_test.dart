import 'package:flutter_test/flutter_test.dart';
import 'package:grocery_pos/features/master_data/categories/domain/entities/category.dart';

void main() {
  final category = Category(
    id: 1,
    name: 'Drinks',
    description: 'Beverages',
    parentId: 7,
    imagePath: 'drinks.png',
    isActive: true,
    sortOrder: 2,
    createdAt: DateTime(2026),
    updatedAt: DateTime(2026),
  );

  test('copyWith can clear nullable fields explicitly', () {
    final updated = category.copyWith(
      clearDescription: true,
      clearParentId: true,
      clearImagePath: true,
    );

    expect(updated.description, isNull);
    expect(updated.parentId, isNull);
    expect(updated.imagePath, isNull);
    expect(updated.isRoot, isTrue);
  });

  test('copyWith preserves nullable fields unless explicitly cleared', () {
    final updated = category.copyWith(name: 'Cold drinks');

    expect(updated.name, 'Cold drinks');
    expect(updated.description, category.description);
    expect(updated.parentId, category.parentId);
    expect(updated.imagePath, category.imagePath);
  });
}
