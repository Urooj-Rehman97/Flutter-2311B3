import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:coffeeshop/Models/userModel.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';

class SignUpController extends GetxController {
  final FirebaseFirestore firebase = FirebaseFirestore.instance;
  final FirebaseAuth auth = FirebaseAuth.instance;
  var isPasswordVisible = false.obs;

  Future<UserCredential?> SignUpMethod(
    String userName,
    String userEmail,
    String userPassword,
  ) async {
    try {
      //CreateUser
     EasyLoading.show(status: "Please wait");
      UserCredential userCredential = await auth.createUserWithEmailAndPassword(
        email: userEmail,
        password: userPassword,
      );
      await userCredential.user!.sendEmailVerification();

      UserModel userModel = UserModel(
        Uid: userCredential.user!.uid,
        UserName: userName,
        UserEmail: userEmail,
        UserPassword: userPassword,
        isAdmin: false,
      );

      //Insert Data into firebase 
firebase.collection("users").doc(userCredential.user!.uid).set(userModel.toMap());
EasyLoading.dismiss();
return userCredential;


    } on FirebaseAuthException catch (e) {
      Get.snackbar("Error", "$e");
    }
    return null;
  }
}
