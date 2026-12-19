import 'package:flutter/material.dart';

import 'screens/categories_screen.dart';

void main() {
  runApp(const RecipeApp());
}

class RecipeApp extends StatelessWidget {
  const RecipeApp({super.key});

  @override
  Widget build(BuildContext context) {
    const darkRed = Color(0xFF24090F);
    const burgundy = Color(0xFF581824);
    const accentRed = Color(0xFF9F3547);
    const cream = Color(0xFFF2E5D5);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Recipe App',

      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: darkRed,
        colorScheme: ColorScheme.fromSeed(
          seedColor: accentRed,
          brightness: Brightness.dark,
          surface: darkRed,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: darkRed,
          foregroundColor: cream,
          centerTitle: false,
          elevation: 0,
        ),
        cardTheme: CardThemeData(
          color: burgundy,
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: cream,
          hintStyle: const TextStyle(color: Color(0xFF725C5C)),
          prefixIconColor: burgundy,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
        ),
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: cream),
          bodyMedium: TextStyle(color: cream),
          titleLarge: TextStyle(color: cream, fontWeight: FontWeight.bold),
        ),
      ),

      home: const CategoriesScreen(),
    );
  }
}
