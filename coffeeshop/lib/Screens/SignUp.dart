import 'package:coffeeshop/Controller/SignUpController.dart';
import 'package:coffeeshop/Screens/Login.dart';
import 'package:coffeeshop/constant.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignUpScreen extends StatelessWidget {
  final _formkey = GlobalKey<FormState>();
  TextEditingController uname = TextEditingController();
  TextEditingController uemail = TextEditingController();
  TextEditingController upassword = TextEditingController();
  SignUpController signupController = Get.put(SignUpController());

  SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Form(
          key: _formkey,
          child: Column(
            children: [
              SizedBox(height: 50),
              Container(
                width: double.infinity,
                height: 200,
                margin: EdgeInsets.all(16.0),
                // child: Image.asset("assets/images/coffee1.png", fit: BoxFit.cover,),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(15)),
                  image: DecorationImage(
                    image: AssetImage("assets/images/coffee1.png"),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              SizedBox(height: 15),
              Text(
                "SignUp",
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Container(
                margin: EdgeInsets.only(left: 16, right: 16),
                child: TextFormField(
                  controller: uname,
                  decoration: InputDecoration(
                    // hint: Text("Enter your Email"),
                    label: Text(
                      "Enter Your Name",
                      style: TextStyle(color: Appconstant.dark, fontSize: 12),
                    ),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Appconstant.dark),
                    ),
                    prefixIcon: Icon(Icons.people),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Appconstant.mainColor),
                    ),
                  ),
                  validator: (value) {
                    if (value == null && value!.isEmpty) {
                      return "Please Enter Your Name";
                    } else if (value.length < 3) {
                      return "User Name must be contain more than 3 letters";
                    }
                    return null;
                  },
                ),
              ),
              SizedBox(height: 10),
              Container(
                margin: EdgeInsets.only(left: 16, right: 16),
                child: TextFormField(
                  controller: uemail,
                  decoration: InputDecoration(
                    // hint: Text("Enter your Email"),
                    label: Text(
                      "Enter Your Email",
                      style: TextStyle(color: Appconstant.dark, fontSize: 12),
                    ),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Appconstant.dark),
                    ),
                    prefixIcon: Icon(Icons.email),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Appconstant.mainColor),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value!.isEmpty) {
                      return "Please Enter Your Email";
                    } else if (!RegExp(
                      r'^[^@]+@[^@]+\.[^@]+',
                    ).hasMatch(value)) {
                      return "Enter Valid Email Address";
                    }
                    return null;
                  },
                ),
              ),
              SizedBox(height: 10),
              Container(
                margin: EdgeInsets.only(left: 16, right: 16),
                child: Obx(
                  () => TextFormField(
                    controller: upassword,
                    obscureText: !signupController.isPasswordVisible.value,
                    decoration: InputDecoration(
                      // hint: Text("Enter your Email"),
                      label: Text(
                        "Enter Your Password",
                        style: TextStyle(color: Appconstant.dark, fontSize: 12),
                      ),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: Appconstant.dark),
                      ),
                      prefixIcon: Icon(Icons.password),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Appconstant.mainColor),
                      ),
                      suffixIcon: GestureDetector(
                        onTap: () {
                          signupController.isPasswordVisible.toggle();
                        },
                        child: signupController.isPasswordVisible.value
                            ? Icon(Icons.visibility_off)
                            : Icon(Icons.visibility),
                      ),
                    ),
                    validator: (value) {
                      if (value == null && value!.isEmpty) {
                        return "Please Enter Your Password";
                      } else if (value.length < 6) {
                        return "Your Password must contain atleast 6 characters";
                      }
                      return null;
                    },
                  ),
                ),
              ),
              SizedBox(height: 5),
              TextButton(
                onPressed: () {
                  Get.to(LoginScreen());
                },
                child: Text(
                  "Already have an Account",
                  style: TextStyle(color: Colors.deepPurple, fontSize: 12),
                ),
              ),

              SizedBox(height: 10),
              ElevatedButton(
                onPressed: () async {
                  if (_formkey.currentState!.validate()) {
                    String name = uname.text.trim();
                    String email = uemail.text.trim();
                    String password = upassword.text.trim();

                    UserCredential? userCredential =
                        await signupController.SignUpMethod(
                          name,
                          email,
                          password,
                        );
                    if (userCredential != null) {
                      Get.snackbar(
                        "Success",
                        "You are register successfully Please Verify Your Email",
                        backgroundColor: Colors.green,
                        colorText: Appconstant.light,
                        snackPosition: SnackPosition.BOTTOM,
                      );
                      Get.to(LoginScreen());
                    }
                  }
                },

                style: ElevatedButton.styleFrom(
                  backgroundColor: Appconstant.mainColor,
                  fixedSize: Size(200, 30),
                ),
                child: Text(
                  "SignUp",
                  style: TextStyle(color: Appconstant.textColor),
                ),
              ),
            ],
          ),
        ),
      ),
    );
    ;
  }
}
