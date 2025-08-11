import 'package:flutter/material.dart';
import 'package:reciepe_api/model/model.dart';
import 'package:reciepe_api/service/recipeservice.dart';

class RecipeProvider extends ChangeNotifier {
  final Recipeapi api = Recipeapi();

  List<Recipe> _recipes = [];
  String _selectedMealType = 'All';
  bool _isLoading = false;
  String? _errorMessage;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  List<Recipe> get recipes {
    if (_selectedMealType == "All") return _recipes;
    return _recipes.where((r) => r.mealType.contains(_selectedMealType)).toList();
  }

  void setMealType(String type) {
    _selectedMealType = type;
    notifyListeners();
  }

  Future<void> loadRecipes() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    try {
      _recipes = await api.fetchRecipe();
    } catch (e) {
      _errorMessage = "Error loading recipes: $e";
      print(_errorMessage);
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<void> searchRecipes(String query) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    try {
      _recipes = await api.fetchRecipeByQuery(query);
    } catch (e) {
      _errorMessage = "Error searching recipes: $e";
      print(_errorMessage);
    }
    _isLoading = false;
    notifyListeners();
  }
}