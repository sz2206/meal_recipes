# 🍽️ Meal Recipes App

A Flutter application for discovering meals and exploring recipes using **TheMealDB API**.

## 📱 About the Project

Meal Recipes is a recipe browsing application that allows users to explore different food categories, search for meals, and view detailed recipe information.

The application uses data from TheMealDB API to display real recipes, ingredients, preparation instructions, and YouTube video links when available.

## ✨ Features

- **Browse Categories** – View different meal categories with images and descriptions.
- **Search Categories** – Quickly find a category by name.
- **Browse Meals** – Explore meals belonging to a selected category.
- **Search Meals** – Search for meals by name.
- **Random Recipe** – Discover a random recipe with one click.
- **Recipe Details** – View recipe images, names, categories, areas, ingredients, and preparation instructions.
- **YouTube Integration** – Open the recipe's YouTube video when available.

## 🛠️ Technologies Used

- Flutter
- Dart
- TheMealDB API
- HTTP package
- URL Launcher package

## 🌐 API

This project uses [TheMealDB API](https://www.themealdb.com/api.php) to retrieve recipe data.

Main endpoints:
- Categories: `categories.php`
- Meals by category: `filter.php`
- Search meals: `search.php`
- Recipe details: `lookup.php`
- Random recipe: `random.php`

## 🚀 Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK
- Visual Studio Code or Android Studio
- Chrome or an Android emulator

### Installation

1. Clone the repository:

   ```bash
   git clone https://github.com/sz2206/meal_recipes.git
   ```

2. Navigate to the project directory:

   ```bash
   cd meal_recipes
   ```

3. Install dependencies:

   ```bash
   flutter pub get
   ```

4. Run the application:

   ```bash
   flutter run
   ```

To run the application in Chrome:

```bash
flutter run -d chrome
```

## 👩‍💻 Author

Developed as part of a Flutter laboratory assignment.