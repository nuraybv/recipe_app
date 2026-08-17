import 'package:dio/dio.dart';

import '../models/recipe.dart';

class ApiService {
  final Dio _dio;

  ApiService()
      : _dio = Dio(
          BaseOptions(
            baseUrl: 'https://dummyjson.com',
            connectTimeout: const Duration(seconds: 10),
            receiveTimeout: const Duration(seconds: 10),
          ),
        );

  Future<List<Recipe>> getRecipes({
    required int limit,
    required int skip,
  }) async {
    try {
      final response = await _dio.get(
        '/recipes',
        queryParameters: {
          'limit': limit,
          'skip': skip,
        },
      );

      final data = response.data as Map<String, dynamic>;

      final recipes = data['recipes'] as List<dynamic>? ?? [];

      return recipes
          .map(
            (json) => Recipe.fromJson(
              json as Map<String, dynamic>,
            ),
          )
          .toList();
    } on DioException catch (e) {
      throw Exception(
        e.message ?? 'Failed to load recipes',
      );
    }
  }

  Future<Recipe> getRecipeById(int id) async {
    try {
      final response = await _dio.get('/recipes/$id');

      return Recipe.fromJson(
        response.data as Map<String, dynamic>,
      );
    } on DioException catch (e) {
      throw Exception(
        e.message ?? 'Failed to load recipe',
      );
    }
  }
}