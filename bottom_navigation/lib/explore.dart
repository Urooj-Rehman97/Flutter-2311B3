import 'package:flutter/material.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color.fromARGB(255, 168, 238, 171),
          title: Text(
            "Explore",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          actions: [
            // Icon(Icons.search)
            // IconButton(onPressed: (){

            // }, icon: Icon(Icons.search))

            Row(
              children: [
                IconButton(onPressed: (){

                }, icon: Icon(Icons.search)),
                
                IconButton(onPressed: (){

                }, icon: Icon(Icons.camera_enhance_outlined)),
                
                IconButton(onPressed: (){

                }, icon: Icon(Icons.more_vert))
              ],
            )
          ],
        ),
      ),
    );
  }
}