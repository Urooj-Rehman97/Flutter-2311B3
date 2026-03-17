import 'package:flutter/material.dart';

class GridViewBuilder extends StatelessWidget {
  GridViewBuilder({super.key});
  var colors = [
    Colors.pink[200],
    Colors.amber[200],
    Colors.blue[200],
    Colors.grey[200],
    Colors.teal[200],
    Colors.pink[200],
    Colors.amber[200],
    Colors.blue[200],
    Colors.grey[200],
    Colors.teal[200],
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount:3,
        ),
        itemBuilder: (context, index) {
          return Container(color: colors[index]);
        },
        itemCount: colors.length,
      ),
    );
  }
}
