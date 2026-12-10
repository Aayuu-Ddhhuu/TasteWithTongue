
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taste_with_tongue/models/meal.dart';
import 'package:taste_with_tongue/services/favorites_storage.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late FavoritesStorage storage;

  final meal = Meal(
    id: '52772',
    name: 'Teriyaki Chicken',
    imageUrl: 'https://example.com/meal.jpg',
    category: 'Chicken',
    area: 'Japanese',
    instructions: 'Cook the chicken.',
    ingredients: ['500g Chicken', '2 tbsp Soy sauce'],
  );

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    storage = FavoritesStorage();
  });

  test('returns an empty list when there are no favorites', () async {
    final favorites = await storage.getFavorites();

    expect(favorites, isEmpty);
  });

  test('saves and loads a favorite meal', () async {
    await storage.addFavorite(meal);

    final favorites = await storage.getFavorites();

    expect(favorites.length, 1);
    expect(favorites.first.name, 'Teriyaki Chicken');
  });

  test('does not add the same meal twice', () async {
    await storage.addFavorite(meal);
    await storage.addFavorite(meal);

    final favorites = await storage.getFavorites();

    expect(favorites.length, 1);
  });

  test('removes a favorite meal', () async {
    await storage.addFavorite(meal);
    await storage.removeFavorite('52772');

    final favorites = await storage.getFavorites();

    expect(favorites, isEmpty);
  });

  test('preserves all meal details when saving and loading', () async {
    await storage.addFavorite(meal);

    final favorites = await storage.getFavorites();
    final savedMeal = favorites.first;

    expect(savedMeal.id, '52772');
    expect(savedMeal.name, 'Teriyaki Chicken');
    expect(savedMeal.imageUrl, 'https://example.com/meal.jpg');
    expect(savedMeal.category, 'Chicken');
    expect(savedMeal.area, 'Japanese');
    expect(savedMeal.instructions, 'Cook the chicken.');
    expect(savedMeal.ingredients, ['500g Chicken', '2 tbsp Soy sauce']);
  });
}
