import 'package:flutter/material.dart';
import 'package:gridview/gridviewbuilder.dart';
import 'package:gridview/image.dart';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text("GridView", style: TextStyle(fontSize: 20)),
          centerTitle: true,
          backgroundColor: Colors.teal,
        ),
body: MyWidget()
// body: GridViewBuilder(),
        // body: Container(
        //   margin: EdgeInsets.all(10),
        //   child: GridView.extent(
        //     maxCrossAxisExtent: 300,
        //     mainAxisSpacing: 10,
        //     crossAxisSpacing: 10,
        //     children: [
        //       Card(
        //         elevation: 10,
        //         shadowColor: Colors.lightGreen,
        //         child: Container(
        //           height: 100,
        //           width: 100,
        //           color: Colors.blueGrey,
        //         ),
        //       ),
        //       Container(height: 100, width: 100, color: Colors.greenAccent),
        //       Container(height: 100, width: 100, color: Colors.amberAccent),
        //       Container(height: 100, width: 100, color: Colors.pink[100]),
        //       Container(height: 100, width: 100, color: Colors.blueGrey),
        //       Container(height: 100, width: 100, color: Colors.greenAccent),
        //       Container(height: 100, width: 100, color: Colors.amberAccent),
        //       Container(height: 100, width: 100, color: Colors.pink[100]),
        //       Container(height: 100, width: 100, color: Colors.blueGrey),
        //       Container(height: 100, width: 100, color: Colors.greenAccent),
        //       Container(height: 100, width: 100, color: Colors.amberAccent),
        //       Container(
        //         height: 100,
        //         width: 100,
        //         color: Colors.pink[100],
        //         child: Padding(
        //           padding: const EdgeInsets.all(16.0),
        //           child: Column(
        //             children: [
        //               Text(
        //                 "Name",
        //                 style: TextStyle(
        //                   fontSize: 20,
        //                   fontWeight: FontWeight.bold,
        //                 ),
        //               ),
        //               SizedBox(height: 10,),
        //               Text(
        //                 "Hello world... Flutter Course.. GridView..",
        //                 style: TextStyle(fontSize: 12),
        //               ),
        //                SizedBox(height: 10,),
        //               ElevatedButton(
        //                 onPressed: () {},
        //                 child: Text("Explore"),
        //                 style: ElevatedButton.styleFrom(
        //                   backgroundColor: Colors.black,
        //                 ),
        //               ),
        //             ],
        //           ),
        //         ),
        //       ),
        //       Container(height: 100, width: 100, color: Colors.blueGrey),
        //       Container(height: 100, width: 100, color: Colors.greenAccent),
        //       Container(height: 100, width: 100, color: Colors.amberAccent),
        //       Container(height: 100, width: 100, color: Colors.pink[100]),
        //     ],
        //   ),
        // ),

//GridView.count

        // child: GridView.count(crossAxisCount: 5,

        // mainAxisSpacing: 10,
        // crossAxisSpacing: 10,
        // children: [
        //   Container(
        //     height: 100,
        //     width: 100,
        //     color: Colors.blueGrey,
        //   ),
        //       Container(
        //     height: 100,
        //     width: 100,
        //     color: Colors.greenAccent,
        //   ),
        //       Container(
        //     height: 100,
        //     width: 100,
        //     color: Colors.amberAccent,
        //   ),
        //       Container(
        //     height: 100,
        //     width: 100,
        //     color: Colors.pink[100],
        //   ),
        //       Container(
        //     height: 100,
        //     width: 100,
        //     color: Colors.blueGrey,
        //   ),
        //       Container(
        //     height: 100,
        //     width: 100,
        //     color: Colors.greenAccent,
        //   ),
        //       Container(
        //     height: 100,
        //     width: 100,
        //     color: Colors.amberAccent,
        //   ),
        //       Container(
        //     height: 100,
        //     width: 100,
        //     color: Colors.pink[100],
        //   ),
        //    Container(
        //     height: 100,
        //     width: 100,
        //     color: Colors.blueGrey,
        //   ),
        //       Container(
        //     height: 100,
        //     width: 100,
        //     color: Colors.greenAccent,
        //   ),
        //       Container(
        //     height: 100,
        //     width: 100,
        //     color: Colors.amberAccent,
        //   ),
        //       Container(
        //     height: 100,
        //     width: 100,
        //     color: Colors.pink[100],
        //   ),
        //    Container(
        //     height: 100,
        //     width: 100,
        //     color: Colors.blueGrey,
        //   ),
        //       Container(
        //     height: 100,
        //     width: 100,
        //     color: Colors.greenAccent,
        //   ),
        //       Container(
        //     height: 100,
        //     width: 100,
        //     color: Colors.amberAccent,
        //   ),
        //       Container(
        //     height: 100,
        //     width: 100,
        //     color: Colors.pink[100],
        //   ),
        // ],
        // ),
      ),
    ),
  );
}
