class Recipe {
  final int id;
  final String image;
  final List<String> ingredients;
  final String name;
  final List<String> instructions; // ✅ it's a list, not a single string
  final List<String> mealType; 
  final String cusine; // ✅ corrected key casing

  Recipe({
    required this.id,
    required this.image,
    required this.ingredients,
    required this.name,
    required this.instructions,
    required this.mealType,
    required this.cusine,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe(
      id: json['id'] ?? 0,
      image: json['image'] ?? '',
      ingredients: List<String>.from(json['ingredients'] ?? []),
      name: json['name'] ?? '',
      instructions: List<String>.from(json['instructions'] ?? []),
      mealType: List<String>.from(json['mealType'] ?? []),
      cusine: json['cusine'] ?? '',
    );
  }
}
