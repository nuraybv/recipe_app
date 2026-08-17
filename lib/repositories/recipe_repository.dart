import '../models/recipe.dart';
import '../services/api_service.dart';

class RecipeRepository {
  final ApiService _apiService;

  RecipeRepository({
    required ApiService apiService,
  }) : _apiService = apiService;

  Future<List<Recipe>> getRecipes({
    required int limit,
    required int skip,
  }) {
    return _apiService.getRecipes(
      limit: limit,
      skip: skip,
    );
  }

  Future<Recipe> getRecipeById(int id) {
    return _apiService.getRecipeById(id);
  }
}