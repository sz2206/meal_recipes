import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/category.dart';
import '../models/meal.dart';

class MealService {
  static const String baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  // 1. Преземање на сите категории
  Future<List<Category>> getCategories() async {
    final url = Uri.parse('$baseUrl/categories.php');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      return (data['categories'] as List)
          .map((json) => Category.fromJson(json))
          .toList();
    } else {
      throw Exception('Failed to load categories');
    }
  }

  // 2. Преземање јадења според категорија
  Future<List<Meal>> getMealsByCategory(String category) async {
    final url = Uri.parse(
      '$baseUrl/filter.php?c=${Uri.encodeQueryComponent(category)}',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      if (data['meals'] == null) {
        return [];
      }

      return (data['meals'] as List)
          .map((json) => Meal.fromJson(json))
          .toList();
    } else {
      throw Exception('Failed to load meals');
    }
  }

  // 3. Пребарување јадења во избрана категорија
  Future<List<Meal>> searchMeals(String query, String category) async {
    final url = Uri.parse(
      '$baseUrl/search.php?s=${Uri.encodeQueryComponent(query)}',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      if (data['meals'] == null) {
        return [];
      }

      final meals = (data['meals'] as List)
          .map((json) => Meal.fromJson(json))
          .toList();

      return meals
          .where(
            (meal) => meal.category?.toLowerCase() == category.toLowerCase(),
          )
          .toList();
    } else {
      throw Exception('Failed to search meals');
    }
  }

  // 4. Преземање детали за конкретен рецепт
  Future<Meal> getMealDetails(String id) async {
    final url = Uri.parse('$baseUrl/lookup.php?i=$id');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      if (data['meals'] == null) {
        throw Exception('Recipe not found');
      }

      return Meal.fromJson(data['meals'][0]);
    } else {
      throw Exception('Failed to load recipe details');
    }
  }

  // 5. Преземање случаен рецепт
  Future<Meal> getRandomMeal() async {
    final url = Uri.parse('$baseUrl/random.php');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      if (data['meals'] == null) {
        throw Exception('Random recipe not found');
      }

      return Meal.fromJson(data['meals'][0]);
    } else {
      throw Exception('Failed to load random recipe');
    }
  }
}
