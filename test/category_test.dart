
import 'package:flutter_test/flutter_test.dart';
import 'package:taste_with_tongue/models/category.dart';

void main() {
  group('Category.fromJson', () {
    test('converts JSON data into a Category object', () {
      final json = {
        'idCategory': '1',
        'strCategory': 'Beef',
        'strCategoryThumb': 'https://example.com/beef.jpg',
      };

      final category = Category.fromJson(json);

      expect(category.id, '1');
      expect(category.name, 'Beef');
      expect(
        category.imageUrl,
        'https://example.com/beef.jpg',
      );
    });

    test('handles missing values safely', () {
      final category = Category.fromJson({});

      expect(category.id, '');
      expect(category.name, '');
      expect(category.imageUrl, '');
    });
  });
}
