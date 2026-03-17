import 'package:flutter/material.dart';

class ContainerWidget extends StatelessWidget {
  const ContainerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        height: 200,
        width: 200,
        color: Colors.grey,
        child: Center(child: Text("Hello World", style: TextStyle(fontSize: 30, color: Colors.black),)),
      ),
    );
  }
}