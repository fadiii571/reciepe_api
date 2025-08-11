import 'package:flutter/material.dart';
import 'package:reciepe_api/view/homescreen.dart';

class Spalshh extends StatelessWidget {
  const Spalshh({super.key});

  @override
  Widget build(BuildContext context) {
    Future.delayed(Duration(seconds: 3), () {
      Navigator.push(context, MaterialPageRoute(builder: (context) =>Homesc() ));
    });
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text("Recipe App",style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold,color: Colors.black),)
          ],
        ),
      ),
    );
  }
}