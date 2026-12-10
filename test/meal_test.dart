
import 'package:flutter_test/flutter_test.dart';
import 'package:taste_with_tongue/models/meal.dart';

void main() {
  group('Meal.fromJson', () {
    test('converts JSON data into a Meal object', () {
      final json = {
        'idMeal': '52772',
        'strMeal': 'Teriyaki Chicken',
        'strMealThumb': 'https://example.com/meal.jpg',
        'strCategory': 'Chicken',
        'strArea': 'Japanese',
        'strInstructions': 'Cook the chicken.',
        'strIngredient1': 'Chicken',
        'strMeasure1': '500g',
        'strIngredient2': 'Soy sauce',
        'strMeasure2': '2 tbsp',
      };

      final meal = Meal.fromJson(json);

      expect(meal.id, '52772');
      expect(meal.name, 'Teriyaki Chicken');
      expect(meal.imageUrl, 'https://example.com/meal.jpg');
      expect(meal.category, 'Chicken');
      expect(meal.area, 'Japanese');
      expect(meal.instructions, 'Cook the chicken.');
      expect(meal.ingredients, ['500g Chicken', '2 tbsp Soy sauce']);
    });

    test('handles missing values safely', () {
      final meal = Meal.fromJson({});

      expect(meal.id, '');
      expect(meal.name, '');
      expect(meal.imageUrl, '');
      expect(meal.ingredients, isEmpty);
    });

    test('handles missing measurements and blank ingredients', () {
      final json = {
        'strIngredient1': 'Chicken',
        'strIngredient2': '   ',
        'strMeasure3': '2 tbsp',
        'strIngredient3': 'Soy sauce',
      };

      final meal = Meal.fromJson(json);

      expect(
        meal.ingredients,
        ['Chicken', '2 tbsp Soy sauce'],
      );
    });
  });
}
