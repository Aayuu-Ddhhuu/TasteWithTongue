

import 'package:material_ui/material_ui.dart';

import '../models/category.dart';
import '../models/meal.dart';
import '../services/meal_api.dart';
import 'meal_list_screen.dart';
import 'meal_detail_screen.dart';
import 'about_screen.dart';

class HomeScreen extends StatefulWidget {
  final MealApi api;

  const HomeScreen({
    super.key,
    required this.api,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<List<Category>> categoriesFuture;
  bool loadingRandomMeal = false;

  @override
  void initState() {
    super.initState();
    categoriesFuture = widget.api.fetchCategories();
  }

  void retryLoading() {
    setState(() {
      categoriesFuture = widget.api.fetchCategories();
    });
  }

  Future<void> openRandomMeal() async {
    setState(() {
      loadingRandomMeal = true;
    });

    try {
      final Meal meal = await widget.api.fetchRandomMeal();

      if (!mounted) return;

      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => MealDetailScreen(
            api: widget.api,
            mealId: meal.id,
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Could not load a random meal. Please try again.',
          ),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          loadingRandomMeal = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    const darkBrown = Color(0xFF3D3029);
    const coffeeBrown = Color(0xFF6B4938);
    const caramel = Color(0xFFD6A36A);
    const cream = Color(0xFFFFF4E6);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'TasteWithTongue',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            tooltip: 'About',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AboutScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: FutureBuilder<List<Category>>(
        future: categoriesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(
                color: coffeeBrown,
              ),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.cloud_off_outlined,
                    size: 55,
                    color: coffeeBrown,
                  ),
                  const SizedBox(height: 12),
                  const Text('Could not load categories.'),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: retryLoading,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          final categories = snapshot.data ?? [];

          if (categories.isEmpty) {
            return const Center(
              child: Text('No categories found.'),
            );
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: darkBrown,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'GOOD FOOD, GREAT MOOD',
                        style: TextStyle(
                          color: caramel,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.5,
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'What are you craving today?',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 21,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Find something delicious to make.',
                        style: TextStyle(
                          color: cream,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 18),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: caramel,
                            foregroundColor: darkBrown,
                            padding: const EdgeInsets.symmetric(
                              vertical: 13,
                            ),
                          ),
                          onPressed: loadingRandomMeal
                              ? null
                              : openRandomMeal,
                          icon: loadingRandomMeal
                              ? const SizedBox(
                                  height: 18,
                                  width: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Icon(Icons.restaurant_menu),
                          label: Text(
                            loadingRandomMeal
                                ? 'Finding a recipe...'
                                : 'Surprise Me With a Recipe',
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const Padding(
                padding: EdgeInsets.fromLTRB(18, 4, 18, 12),
                child: Row(
                  children: [
                    Icon(
                      Icons.restaurant,
                      color: coffeeBrown,
                    ),
                    SizedBox(width: 8),
                    Text(
                      'Explore Categories',
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                        color: darkBrown,
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.fromLTRB(14, 0, 14, 16),
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 13,
                    mainAxisSpacing: 13,
                    childAspectRatio: 0.83,
                  ),
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    final category = categories[index];

                    return Card(
                      elevation: 3,
                      color: Colors.white,
                      clipBehavior: Clip.antiAlias,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(17),
                      ),
                      child: InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => MealListScreen(
                                api: widget.api,
                                category: category,
                              ),
                            ),
                          );
                        },
                        child: Column(
                          children: [
                            Expanded(
                              child: Image.network(
                                category.imageUrl,
                                width: double.infinity,
                                fit: BoxFit.cover,
                                errorBuilder:
                                    (context, error, stackTrace) {
                                  return const Center(
                                    child: Icon(
                                      Icons.restaurant,
                                      size: 42,
                                      color: coffeeBrown,
                                    ),
                                  );
                                },
                              ),
                            ),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                vertical: 12,
                                horizontal: 6,
                              ),
                              color: cream,
                              child: Text(
                                category.name,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: darkBrown,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
