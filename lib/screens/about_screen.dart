

import 'package:material_ui/material_ui.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  static const Color darkBrown = Color(0xFF3D3029);
  static const Color coffeeBrown = Color(0xFF6B4938);
  static const Color caramel = Color(0xFFD6A36A);
  static const Color cream = Color(0xFFFFF4E6);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About TasteWithTongue'),
        centerTitle: true,
      ),
      body: Container(
        width: double.infinity,
        color: cream,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const SizedBox(height: 20),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  vertical: 32,
                  horizontal: 20,
                ),
                decoration: BoxDecoration(
                  color: darkBrown,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(5),
                      decoration: const BoxDecoration(
                        color: caramel,
                        shape: BoxShape.circle,
                      ),
                      child: const CircleAvatar(
                        radius: 65,
                        backgroundImage:
                            AssetImage('assets/images/profile.jpg'),
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Dhungana Ayush',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                        color: cream,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Student ID: 2024591151',
                      style: TextStyle(
                        fontSize: 15,
                        color: Color(0xFFE8D5C4),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 9,
                      ),
                      decoration: BoxDecoration(
                        color: caramel,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'IT Engineering Student',
                        style: TextStyle(
                          color: darkBrown,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: darkBrown.withValues(alpha: 0.08),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(
                          Icons.restaurant_menu,
                          color: coffeeBrown,
                          size: 27,
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'TasteWithTongue',
                            style: TextStyle(
                              fontSize: 21,
                              fontWeight: FontWeight.bold,
                              color: darkBrown,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    const Text(
                      'Discover delicious recipes from around the world. '
                      'Explore different food categories, search for meals, '
                      'and find inspiration for your next dish.',
                      style: TextStyle(
                        fontSize: 15,
                        height: 1.6,
                        color: coffeeBrown,
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Divider(color: cream),
                    const SizedBox(height: 10),
                    const Row(
                      children: [
                        Icon(
                          Icons.api,
                          size: 18,
                          color: coffeeBrown,
                        ),
                        SizedBox(width: 8),
                        Text(
                          'Powered by TheMealDB API',
                          style: TextStyle(
                            fontSize: 14,
                            color: coffeeBrown,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              const Text(
                'Made with Flutter',
                style: TextStyle(
                  color: coffeeBrown,
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}
