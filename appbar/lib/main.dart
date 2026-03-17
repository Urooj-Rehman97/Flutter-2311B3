import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            "MyFlutterApp",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          backgroundColor: Colors.amber,
        
          // leading: Icon(Icons.menu),
        ),
        drawer: Drawer(
          child: ListView(
            children: [
               UserAccountsDrawerHeader(
            accountName: Text("Urooj Rehman"),
            accountEmail: Text("urooj@gmail.com"),
            currentAccountPicture: CircleAvatar(child: Text("U"),),
          ),
            ],
          )
        ),
      ),
    ),
  );
}
