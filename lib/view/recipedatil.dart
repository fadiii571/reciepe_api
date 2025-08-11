import 'package:flutter/material.dart';
import 'package:reciepe_api/model/model.dart';

class Detail extends StatelessWidget {
  const Detail({Key? key, required this.recipe}) : super(key: key);
  final Recipe recipe;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(recipe.name),
      ),
      body: Center(
        child: Column(
          
          children: [
            Image.network(recipe.image),
            Text(recipe.cusine),
            Text('${recipe.mealType.join(',')}'),
            Text("Ingredienyts:", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
           ...recipe.ingredients.map((inc)=>Text(".  $inc")),
           Text("Instructions:", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
           ...recipe.instructions.map((inc)=>Text(".  $inc")),
          ],
        ),
      ),
    );
  }
}