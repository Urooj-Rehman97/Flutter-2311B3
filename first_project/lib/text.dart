import 'package:flutter/material.dart';

class TextWidget extends StatelessWidget {
  const TextWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return  Center(
        child: Text("Miss Urooj Rehman", style: TextStyle(color: Colors.black, fontSize: 30),),
      );
  }
}