import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reciepe_api/provider/reciepiprovider.dart';
import 'package:reciepe_api/view/homescreen.dart';
import 'package:reciepe_api/view/spalsh.dart';

void main() {
  runApp(ChangeNotifierProvider(create: (context) => RecipeProvider(),child:  MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
       
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      debugShowCheckedModeBanner: false,
      home:Spalshh(),
    );
  }
}


