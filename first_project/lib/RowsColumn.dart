import 'package:flutter/material.dart';

class RowsColumnWidget extends StatelessWidget {
  const RowsColumnWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
     
        // child: Row(
        //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        //   crossAxisAlignment: CrossAxisAlignment.start,
        //   children: [
        //     Text("1", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.black),),
        //     Text("2", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.black),),
        //     Text("3", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.black),),
        //     Text("4", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.black),),
        //     Text("5", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.black),),
        //   ],
        // ),

        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                height: 100,
                width:100,
                color: Colors.green,
                // margin: EdgeInsets.all(10),
                margin: EdgeInsets.only(top:10, bottom: 20),
              ),
                Container(
                height: 100,
                width:100,
                color: Colors.lightBlueAccent,
              ),
                Container(
                height: 100,
                width:100,
                color: Colors.amberAccent,
              ),
                Container(
                height: 100,
                width:100,
                color: Colors.grey,
              ),
                Container(
                height: 100,
                width:100,
                color: Colors.green,
              ),
                Container(
                height: 100,
                width:100,
                color: Colors.tealAccent,
              )
            ],
          ),
        )
      
    );
}
}