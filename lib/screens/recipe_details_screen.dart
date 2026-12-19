import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/meal.dart';
import '../services/meal_service.dart';

class RecipeDetailsScreen extends StatefulWidget {
  final String mealId;

  const RecipeDetailsScreen({super.key, required this.mealId});

  @override
  State<RecipeDetailsScreen> createState() => _RecipeDetailsScreenState();
}

class _RecipeDetailsScreenState extends State<RecipeDetailsScreen> {
  final MealService mealService = MealService();

  Meal? meal;
  bool isLoading = true;

  static const cream = Color(0xFFF2E5D5);
  static const darkRed = Color(0xFF24090F);
  static const burgundy = Color(0xFF581824);
  static const accentRed = Color(0xFF9F3547);
  static const mutedCream = Color(0xFFD8B9B8);

  @override
  void initState() {
    super.initState();
    loadRecipe();
  }

  Future<void> loadRecipe() async {
    try {
      final result = await mealService.getMealDetails(widget.mealId);

      if (!mounted) return;

      setState(() {
        meal = result;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> openYoutube(String url) async {
    final uri = Uri.tryParse(url);

    if (uri == null) return;

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Text(
        title,
        textAlign: TextAlign.left,
        style: const TextStyle(
          fontSize: 23,
          fontWeight: FontWeight.bold,
          color: cream,
        ),
      ),
    );
  }

  Widget buildInstructions(String instructions) {
    final steps = instructions
        .split(RegExp(r'(?<=[.!?])\s+'))
        .where((step) => step.trim().isNotEmpty)
        .toList();

    return Align(
      alignment: Alignment.centerLeft,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: steps.asMap().entries.map((entry) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 16,
                  backgroundColor: accentRed,
                  child: Text(
                    '${entry.key + 1}',
                    style: const TextStyle(
                      color: cream,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    entry.value.trim(),
                    textAlign: TextAlign.left,
                    style: const TextStyle(
                      fontSize: 15,
                      height: 1.6,
                      color: mutedCream,
                    ),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget buildInfo(String label, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: cream, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(color: mutedCream, fontSize: 12),
                ),
                const SizedBox(height: 3),
                Text(
                  value,
                  style: const TextStyle(
                    color: cream,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkRed,

      appBar: AppBar(
        title: const Text(
          'Recipe Details',
          style: TextStyle(color: cream, fontWeight: FontWeight.bold),
        ),
        backgroundColor: burgundy,
        foregroundColor: cream,
        iconTheme: const IconThemeData(color: cream),
        elevation: 0,
      ),

      body: isLoading
          ? const Center(child: CircularProgressIndicator(color: accentRed))
          : meal == null
          ? const Center(
              child: Text(
                'Could not load recipe',
                style: TextStyle(color: cream),
              ),
            )
          : SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // IMAGE LEFT, RECIPE INFO RIGHT
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.network(
                            meal!.image,
                            width: 190,
                            height: 190,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                width: 190,
                                height: 190,
                                color: burgundy,
                                child: const Icon(
                                  Icons.restaurant,
                                  size: 55,
                                  color: cream,
                                ),
                              );
                            },
                          ),
                        ),

                        const SizedBox(width: 16),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                meal!.name,
                                textAlign: TextAlign.left,
                                style: const TextStyle(
                                  fontSize: 23,
                                  height: 1.2,
                                  fontWeight: FontWeight.bold,
                                  color: cream,
                                ),
                              ),

                              const SizedBox(height: 18),

                              buildInfo(
                                'Category',
                                meal!.category ?? 'Unknown',
                                Icons.restaurant_menu,
                              ),

                              buildInfo(
                                'Area',
                                meal!.area ?? 'Unknown',
                                Icons.public,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 30),

                    // INGREDIENTS
                    sectionTitle('Ingredients'),

                    ...meal!.ingredients.map(
                      (ingredient) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 7),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.check_circle,
                              color: accentRed,
                              size: 20,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                ingredient,
                                textAlign: TextAlign.left,
                                style: const TextStyle(
                                  fontSize: 15,
                                  color: mutedCream,
                                  height: 1.4,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 28),

                    // INSTRUCTIONS
                    sectionTitle('Instructions'),

                    buildInstructions(
                      meal!.instructions?.trim().isNotEmpty == true
                          ? meal!.instructions!
                          : 'No instructions available.',
                    ),

                    const SizedBox(height: 20),

                    // YOUTUBE BUTTON
                    if (meal!.youtube != null &&
                        meal!.youtube!.trim().isNotEmpty)
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            openYoutube(meal!.youtube!);
                          },
                          icon: const Icon(Icons.play_circle, color: burgundy),
                          label: const Text(
                            'Watch on YouTube',
                            style: TextStyle(
                              color: burgundy,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: cream,
                            foregroundColor: burgundy,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
    );
  }
}
