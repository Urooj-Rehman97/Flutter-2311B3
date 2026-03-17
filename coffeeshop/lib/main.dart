import 'package:coffeeshop/Screens/ForgetPassword.dart';
import 'package:coffeeshop/Screens/Login.dart';
import 'package:coffeeshop/Screens/SignUp.dart';
import 'package:coffeeshop/Screens/SplashScreen.dart';
import 'package:coffeeshop/Screens/welcome.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:coffeeshop/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
     await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
     
  );
  runApp(MyAPP());
}

class MyAPP extends StatelessWidget {
  const MyAPP({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      // home: SplashScreen()
      // home: ForgetPassScreen(),
       builder: EasyLoading.init(),

      home: SignUpScreen(),
    );
  }
}
