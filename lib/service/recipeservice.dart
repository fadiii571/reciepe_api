import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:reciepe_api/model/model.dart';

class Recipeapi {
  final String baseUrl = 'https://dummyjson.com/recipes';

  Future<List<Recipe>> fetchRecipe() async {
    try {
      final response = await http.get(Uri.parse(baseUrl));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        List recipeJson = data['recipes'];
        return recipeJson.map((json) => Recipe.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load recipes: ${response.statusCode}');
      }
    } catch (e) {
      print('API fetchRecipe error: $e');
      rethrow;
    }
  }

  Future<List<Recipe>> fetchRecipeByQuery(String query) async {
    final String url = '$baseUrl/search?q=${Uri.encodeComponent(query)}';
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        List recipeJson = data['recipes']; // ✅ Correct key
        return recipeJson.map((json) => Recipe.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load search results: ${response.statusCode}');
      }
    } catch (e) {
      print('API fetchRecipeByQuery error: $e');
      rethrow;
    }
  }
}