import 'dart:async';

import 'package:coffeeshop/Screens/welcome.dart';
import 'package:coffeeshop/constant.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
   @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 3), ()=>{
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context){
        return WelcomeScreen();
      }))
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: Appconstant.mainColor,
        child: Center(child: Text("CoffeeShop", style: TextStyle(fontSize: 30, fontFamily: Appconstant.headingfont, color: Appconstant.textColor), )),
      ),
    );
  }
}