
import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import '../services/meal_api.dart';
import '../services/favorites_storage.dart';

class MealDetailScreen extends StatefulWidget {
  final MealApi api;
  final String mealId;

  const MealDetailScreen({
    super.key,
    required this.api,
    required this.mealId,
  });

  @override
  State<MealDetailScreen> createState() =>
      _MealDetailScreenState();
}

class _MealDetailScreenState
    extends State<MealDetailScreen> {
  final FavoritesStorage storage = FavoritesStorage();

  late Future<Meal> mealFuture;

  bool isFavorite = false;
  bool isCheckingFavorite = true;

  @override
  void initState() {
    super.initState();
    mealFuture = widget.api.fetchMealDetails(widget.mealId);
    checkFavorite();
  }

  Future<void> checkFavorite() async {
    final favorites = await storage.getFavorites();

    if (!mounted) return;

    setState(() {
      isFavorite =
          favorites.any((meal) => meal.id == widget.mealId);
      isCheckingFavorite = false;
    });
  }

  Future<void> toggleFavorite(Meal meal) async {
    if (isFavorite) {
      await storage.removeFavorite(meal.id);
    } else {
      await storage.addFavorite(meal);
    }

    if (!mounted) return;

    setState(() {
      isFavorite = !isFavorite;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isFavorite
              ? 'Added to favorites'
              : 'Removed from favorites',
        ),
      ),
    );
  }

  void retryLoading() {
    setState(() {
      mealFuture = widget.api.fetchMealDetails(widget.mealId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recipe Details'),
      ),
      body: FutureBuilder<Meal>(
        future: mealFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Could not load recipe details.',
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: retryLoading,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          if (!snapshot.hasData) {
            return const Center(
              child: Text('Recipe not found.'),
            );
          }

          final meal = snapshot.data!;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    meal.imageUrl,
                    width: double.infinity,
                    height: 230,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return const SizedBox(
                        height: 230,
                        child: Center(
                          child: Icon(
                            Icons.restaurant,
                            size: 60,
                          ),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 16),

                Row(
                  children: [
                    Expanded(
                      child: Text(
                        meal.name,
                        style: Theme.of(context)
                            .textTheme.headlineSmall,
                      ),
                    ),
                    IconButton(
                      onPressed: isCheckingFavorite
                          ? null
                          : () => toggleFavorite(meal),
                      icon: Icon(
                        isFavorite
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: Colors.red,
                        size: 30,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                Text('Category: ${meal.category}'),
                Text('Area: ${meal.area}'),

                const SizedBox(height: 24),

                const Text(
                  'Ingredients',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                ...meal.ingredients.map(
                  (ingredient) => Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 4,
                    ),
                    child: Row(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.circle, size: 8),
                        const SizedBox(width: 10),
                        Expanded(child: Text(ingredient)),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                const Text(
                  'Cooking Instructions',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  meal.instructions.isEmpty
                      ? 'No instructions available.'
                      : meal.instructions,
                  style: const TextStyle(
                    fontSize: 15,
                    height: 1.6,
                  ),
                ),

                const SizedBox(height: 30),
              ],
            ),
          );
        },
      ),
    );
  }
}
