class Meal {
  final String id;
  final String name;
  final String image;
  final String? category;
  final String? area;
  final String? instructions;
  final String? youtube;
  final List<String> ingredients;

  Meal({
    required this.id,
    required this.name,
    required this.image,
    this.category,
    this.area,
    this.instructions,
    this.youtube,
    this.ingredients = const [],
  });

  factory Meal.fromJson(Map<String, dynamic> json) {
    List<String> ingredientsList = [];

    for (int i = 1; i <= 20; i++) {
      final ingredient = json['strIngredient$i'];

      if (ingredient != null && ingredient.toString().trim().isNotEmpty) {
        final measure = json['strMeasure$i'] ?? '';

        ingredientsList.add(
          '${measure.toString().trim()} ${ingredient.toString().trim()}',
        );
      }
    }

    return Meal(
      id: json['idMeal'],
      name: json['strMeal'],
      image: json['strMealThumb'],
      category: json['strCategory'],
      area: json['strArea'],
      instructions: json['strInstructions'],
      youtube: json['strYoutube'],
      ingredients: ingredientsList,
    );
  }
}
