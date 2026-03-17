import 'package:coffeeshop/Screens/Login.dart';
import 'package:coffeeshop/constant.dart';
import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          height: double.infinity,
          width: double.infinity,
          decoration: BoxDecoration(
            // color: Appconstant.dark,
            // border:Border.all(color: Appconstant.mainColor, width: 3),
            // borderRadius: BorderRadius.circular(20)
            // borderRadius: BorderRadius.only(topLeft: Radius.circular(20), bottomRight: Radius.circular(20))
            // shape: BoxShape.circle
            image: DecorationImage(
              image: AssetImage("assets/images/welcome.jpg"),
              fit: BoxFit.cover,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.only(left: 20, right: 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 200),
                Text(
                  "Fall in Love with Coffee in Blissful Delight",
                  style: TextStyle(
                    color: Appconstant.textColor,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  "Good coffee, great company, and a warm smile await",
                  style: TextStyle(
                    color: Appconstant.textColor,
                    fontSize: 10,
                    wordSpacing: 2,
                  ),
                ),
                SizedBox(height: 30),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return LoginScreen();
                        },
                      ),
                    );
                  },
                  child: Text(
                    "Get Started",
                    style: TextStyle(color: Appconstant.textColor),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Appconstant.mainColor,
                    fixedSize: Size(200, 30),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
