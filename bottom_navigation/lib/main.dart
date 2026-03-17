import 'package:bottom_navigation/explore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  runApp(HomeScreen());
  
}
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color.fromARGB(255, 168, 238, 171),
          title: Text(
            "BottomNavBar",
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
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Hello, This is Our Bottom Navigation Bar"),
              SizedBox(
                height: 20,
              ),
              ElevatedButton(
                onPressed: () {
                  // print("Pressed!!!!");
                  // Navigator.push(context, MaterialPageRoute(builder: (context){
                  //   return ExploreScreen();
                  // }));
                  Get.to(ExploreScreen());
                },
                child: Text("Explore"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 168, 238, 171),
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: const Color.fromARGB(255, 168, 238, 171),
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
            BottomNavigationBarItem(icon: Icon(Icons.people), label: "Account"),
            BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: "Menu"),
          ],
        ),
      ),
    );
  }
}