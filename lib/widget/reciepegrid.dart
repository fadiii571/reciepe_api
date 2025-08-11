import 'package:flutter/material.dart';
import 'package:reciepe_api/model/model.dart';

class ReciepeGrids extends StatelessWidget {
  final Recipe recipies;
  const ReciepeGrids({super.key,required this.recipies});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        crossAxisAlignment:CrossAxisAlignment.center,
        children: [
          Expanded(child: Image.network(recipies.image,
          
          )),
          Text(recipies.name)
        ],
      ),
    );
  }
}