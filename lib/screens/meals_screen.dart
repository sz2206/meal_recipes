import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../services/meal_service.dart';
import '../widgets/meal_card.dart';
import 'recipe_details_screen.dart';

class MealsScreen extends StatefulWidget {
  final String category;

  const MealsScreen({super.key, required this.category});

  @override
  State<MealsScreen> createState() => _MealsScreenState();
}

class _MealsScreenState extends State<MealsScreen> {
  final MealService mealService = MealService();

  List<Meal> meals = [];
  List<Meal> filteredMeals = [];

  bool isLoading = true;

  static const cream = Color(0xFFF2E5D5);
  static const darkRed = Color(0xFF24090F);
  static const burgundy = Color(0xFF581824);
  static const accentRed = Color(0xFF9F3547);

  @override
  void initState() {
    super.initState();
    loadMeals();
  }

  Future<void> loadMeals() async {
    try {
      final result = await mealService.getMealsByCategory(widget.category);

      if (!mounted) return;

      setState(() {
        meals = result;
        filteredMeals = result;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> searchMeals(String query) async {
    if (query.trim().isEmpty) {
      setState(() {
        filteredMeals = meals;
      });
      return;
    }

    try {
      final result = await mealService.searchMeals(query, widget.category);

      if (!mounted) return;

      setState(() {
        filteredMeals = result;
      });
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Search failed')));
    }
  }

  void openRecipe(String mealId) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => RecipeDetailsScreen(mealId: mealId),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkRed,
      appBar: AppBar(
        title: Text(
          widget.category,
          style: const TextStyle(
            color: cream,
            fontWeight: FontWeight.bold,
            fontSize: 21,
          ),
        ),
        backgroundColor: burgundy,
        foregroundColor: cream,
        iconTheme: const IconThemeData(color: cream),
        elevation: 0,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              onChanged: searchMeals,
              style: const TextStyle(color: darkRed, fontSize: 16),
              decoration: InputDecoration(
                hintText: 'Search meals...',
                hintStyle: const TextStyle(color: Color(0xFF725C5C)),
                prefixIcon: const Icon(Icons.search, color: burgundy),
                filled: true,
                fillColor: cream,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Expanded(
            child: isLoading
                ? const Center(
                    child: CircularProgressIndicator(color: accentRed),
                  )
                : filteredMeals.isEmpty
                ? const Center(
                    child: Text(
                      'No meals found',
                      style: TextStyle(color: cream, fontSize: 17),
                    ),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.all(12),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 4,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 0.85,
                        ),
                    itemCount: filteredMeals.length,
                    itemBuilder: (context, index) {
                      final meal = filteredMeals[index];

                      return MealCard(
                        meal: meal,
                        onTap: () {
                          openRecipe(meal.id);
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
