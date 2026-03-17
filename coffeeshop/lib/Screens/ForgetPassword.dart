import 'package:coffeeshop/constant.dart';
import 'package:flutter/material.dart';

class ForgetPassScreen extends StatelessWidget {
  const ForgetPassScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        child: Column(
          children: [
            SizedBox(
              height: 50,
            ),
            Container(
              width: double.infinity,
              height:200,
              margin: EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                image: DecorationImage(image: AssetImage("assets/images/coffee1.png"), fit: BoxFit.cover),
                borderRadius: BorderRadius.circular(16.0)
              ),
            ),
            Container(
              margin: EdgeInsets.all(16.0),
              child: TextFormField(
                decoration: InputDecoration(
                  // hint: Text("Enter Your Email")
                  label: Text("Enter Your Email",
                  style: TextStyle(color: Appconstant.dark, fontSize: 12),),
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: Appconstant.dark),
                    
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Appconstant.mainColor)
                  ),
                  
                ),
              ),
            ),
             SizedBox(height: 10,),
              ElevatedButton(
                onPressed: () {},

                style: ElevatedButton.styleFrom(
                  backgroundColor: Appconstant.mainColor,
                  fixedSize: Size(200, 30),
                ),
                child: Text(
                  "Submit",
                  style: TextStyle(color: Appconstant.textColor),
                ),
              ),

          ],
        )
      ),
    );
  }
}