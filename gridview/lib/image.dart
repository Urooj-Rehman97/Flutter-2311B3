import 'package:flutter/material.dart';

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 300,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Image.asset("assets/images/flower.jpg"),
          Text("Flower", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, fontFamily: "MainFont"),)
        ],
      ),
    );
  }
}