import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';

class LoginController extends GetxController{
  FirebaseFirestore firebase = FirebaseFirestore.instance;
  FirebaseAuth auth = FirebaseAuth.instance;
  var isPasswordVisible = false.obs;

  Future<UserCredential?> LoginMethod(
    String UserEmail,
    String UserPassword
  ) async{
try{
 EasyLoading.show(status: "Please Wait");
  UserCredential userCredential = await auth.signInWithEmailAndPassword(email: UserEmail, password: UserPassword);
  EasyLoading.dismiss();
  return userCredential;
}on FirebaseAuthException catch (e) {
      Get.snackbar("Error", "$e" ?? "Some Error");
    }

  }
}