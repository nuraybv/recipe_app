import 'package:flutter/material.dart';

import 'repositories/recipe_repository.dart';
import 'screens/home_screen.dart';
import 'services/api_service.dart';

void main() {
  final apiService = ApiService();

  final recipeRepository = RecipeRepository(
    apiService: apiService,
  );

  runApp(
    RecipeApp(
      repository: recipeRepository,
    ),
  );
}

class RecipeApp extends StatelessWidget {
  final RecipeRepository repository;

  const RecipeApp({
    super.key,
    required this.repository,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Recipe App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.orange,
        ),
        useMaterial3: true,
      ),
      home: HomeScreen(
        repository: repository,
      ),
    );
  }
}