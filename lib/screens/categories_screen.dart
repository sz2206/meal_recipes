import 'package:flutter/material.dart';

import '../models/category.dart';
import '../services/meal_service.dart';
import '../widgets/category_card.dart';
import 'meals_screen.dart';
import 'recipe_details_screen.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  final MealService mealService = MealService();

  List<Category> categories = [];
  List<Category> filteredCategories = [];

  bool isLoading = true;

  static const cream = Color(0xFFF2E5D5);
  static const darkRed = Color(0xFF24090F);
  static const burgundy = Color(0xFF581824);
  static const accentRed = Color(0xFF9F3547);

  @override
  void initState() {
    super.initState();
    loadCategories();
  }

  Future<void> loadCategories() async {
    try {
      final result = await mealService.getCategories();

      if (!mounted) return;

      setState(() {
        categories = result;
        filteredCategories = result;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });
    }
  }

  void searchCategories(String query) {
    setState(() {
      filteredCategories = categories
          .where(
            (category) =>
                category.name.toLowerCase().contains(query.toLowerCase()),
          )
          .toList();
    });
  }

  Future<void> openRandomRecipe() async {
    try {
      final meal = await mealService.getRandomMeal();

      if (!mounted) return;

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => RecipeDetailsScreen(mealId: meal.id),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not load random recipe')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkRed,
      appBar: AppBar(
        title: const Text(
          'Recipe App',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 23,
            color: cream,
          ),
        ),
        backgroundColor: burgundy,
        foregroundColor: cream,
        iconTheme: const IconThemeData(color: cream),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.shuffle, color: cream, size: 26),
            tooltip: 'Random Recipe',
            onPressed: openRandomRecipe,
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 18, 16, 10),
            child: TextField(
              onChanged: searchCategories,
              style: const TextStyle(color: darkRed, fontSize: 16),
              decoration: InputDecoration(
                hintText: 'Search categories...',
                hintStyle: const TextStyle(color: Color(0xFF725C5C)),
                prefixIcon: const Icon(Icons.search, color: burgundy),
                filled: true,
                fillColor: cream,
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 16,
                  horizontal: 16,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(color: accentRed, width: 2),
                ),
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(18, 12, 18, 12),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Explore Categories',
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  color: cream,
                ),
              ),
            ),
          ),
          Expanded(
            child: isLoading
                ? const Center(
                    child: CircularProgressIndicator(color: accentRed),
                  )
                : filteredCategories.isEmpty
                ? const Center(
                    child: Text(
                      'No categories found',
                      style: TextStyle(color: cream, fontSize: 17),
                    ),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.fromLTRB(12, 4, 12, 20),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 4,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 0.85,
                        ),
                    itemCount: filteredCategories.length,
                    itemBuilder: (context, index) {
                      final category = filteredCategories[index];

                      return CategoryCard(
                        category: category,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  MealsScreen(category: category.name),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
