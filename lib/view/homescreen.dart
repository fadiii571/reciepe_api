import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reciepe_api/provider/reciepiprovider.dart';
import 'package:reciepe_api/view/recipedatil.dart';
import 'package:reciepe_api/widget/reciepegrid.dart';

class Homesc extends StatefulWidget {
  const Homesc({super.key});

  @override
  State<Homesc> createState() => _HomescState();
}

class _HomescState extends State<Homesc> with SingleTickerProviderStateMixin {
  late TabController tcontroller;
  final mealTypes = ['All', 'Snack', 'Breakfast', 'Lunch', 'Dinner'];
  @override
void initState() {
  super.initState();
  tcontroller = TabController(length: mealTypes.length, vsync: this);

  WidgetsBinding.instance.addPostFrameCallback((_) {
    Provider.of<RecipeProvider>(context, listen: false).loadRecipes();
  });

  tcontroller.addListener(() {
    if (tcontroller.indexIsChanging) {
      final selectedtype = mealTypes[tcontroller.index];
      Provider.of<RecipeProvider>(context, listen: false).setMealType(selectedtype);
    }
  });
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Recipe app',style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: FontWeight.bold),),
        bottom: TabBar(
          controller: tcontroller,
          isScrollable: true,
          tabs: mealTypes.map((e) => Tab(text: e)).toList(),
        ),
      ),
      body:
          Provider.of<RecipeProvider>(context).isLoading
              ? Center(child: CircularProgressIndicator())
              : GridView.builder(
                itemCount: Provider.of<RecipeProvider>(context).recipes.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 3 / 4,
                ),
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => Detail(recipe: Provider.of<RecipeProvider>(context).recipes[index]))),
                    child: ReciepeGrids(
                      recipies:
                          Provider.of<RecipeProvider>(context).recipes[index],
                    ),
                  );
                },
              ),
    );
  }
}
