import 'package:coffeeshop/Controller/LoginController.dart';
import 'package:coffeeshop/Screens/HomeScreen.dart';
import 'package:coffeeshop/Screens/SignUp.dart';
import 'package:coffeeshop/constant.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginScreen extends StatelessWidget {
  final _formkey = GlobalKey<FormState>();
  TextEditingController uemail = TextEditingController();
  TextEditingController upassword = TextEditingController();
  LoginController loginController = Get.put(LoginController());
   LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Form(
            key: _formkey,
            child: Column(
              children: [
                SizedBox(
                  height: 50,
                ),
                Container(
                  width: double.infinity,
                  height: 200,
                  margin: EdgeInsets.all(16.0),
                  // child: Image.asset("assets/images/coffee1.png", fit: BoxFit.cover,),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(15)),
                    image: DecorationImage(
                      image: AssetImage("assets/images/coffee1.png"),
                      fit: BoxFit.cover
                  ),
                  )
                ),
                SizedBox(
                  height: 15,
                ),
                Text("Login", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),),
                SizedBox(
                  height: 10,
                ),
                Container(
                  margin: EdgeInsets.only(left: 16, right: 16),
                  child: TextFormField(
                    controller: uemail,
                    decoration: InputDecoration(
                      // hint: Text("Enter your Email"),
                      label: Text("Enter Your Email", style: TextStyle(color: Appconstant.dark, fontSize: 12),),
                      border: OutlineInputBorder(borderSide: BorderSide(color: Appconstant.dark)),
                      prefixIcon: Icon(Icons.email),
                      focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Appconstant.mainColor))                    
                    ),
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                 Container(
                  margin: EdgeInsets.only(left: 16, right: 16),
                  child: TextFormField(
                    controller: upassword,
                    decoration: InputDecoration(
                      // hint: Text("Enter your Email"),
                      label: Text("Enter Your Password", style: TextStyle(color: Appconstant.dark, fontSize: 12),),
                      border: OutlineInputBorder(borderSide: BorderSide(color: Appconstant.dark)),
                      prefixIcon: Icon(Icons.password),
                      focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Appconstant.mainColor)),
                      suffixIcon: Icon(Icons.remove_red_eye)
                    ),
                  ),
                ),
                  SizedBox(
                  height: 5,
                ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                
                Text("Forget Password?", style: TextStyle(color: Colors.deepPurple, fontSize: 12,),),
                InkWell(onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context){
                        return SignUpScreen();
                      }));
                }, child: Text("Create New Account", style: TextStyle(color: Colors.deepPurple, fontSize: 12),))
               
                ],
              ),
              SizedBox(
                height: 10,
              ),
               ElevatedButton(
                    onPressed: () async{
                      // if(_formkey.currentState.validate()){

                      // }
                      String email = uemail.text.trim();
                      String password = upassword.text.trim();

                      UserCredential? userCredential = await loginController.LoginMethod(email, password);
                      if(userCredential != null){
                        if(userCredential.user!.emailVerified){
                          Get.snackbar("Success", "Login Successfully");
                          Get.to(HomneScreen());
                        }else{
                          Get.snackbar("Error", "Please Verify your Email");
                        }
                      }else{
                        Get.snackbar("Error", "Invalid Credential");
                      }
                    },
                   
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Appconstant.mainColor,
                      fixedSize: Size(200, 30),
                    ),
                     child: Text(
                      "Login",
                      style: TextStyle(color: Appconstant.textColor),
                    ),
                  ),
                
              ],
            ),
        ),
      ),
    );
  }
}