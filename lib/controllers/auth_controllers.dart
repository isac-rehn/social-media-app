import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:socialmediaapp/services/firebase_services.dart';

class AuthControllers extends GetxController {
  FirebaseAuth firebaseInstance = FirebaseAuth.instance;
  FirebaseFirestore fireStore = FirebaseFirestore.instance;
  var isPasswordVisible = false.obs;
  final GoogleSignIn _googleSignIn = GoogleSignIn();
  Rx<QuerySnapshot<Map<String, dynamic>>?> profileData =
      Rx<QuerySnapshot<Map<String, dynamic>>?>(null);

  var isChecked = false.obs;
  RxBool isLoading = false.obs;
  RxBool isLoadingProfile = false.obs;
  RxBool isLoadingUpdateProfile = false.obs;

  static String currentUserName = "";

  void toggleChecked() {
    isChecked.value = !isChecked.value;
  }

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  Future<void> getProfileData() async {
    try {
      //isLoadingProfile.value = isLoading;
      var data = await FirebaseServices.USER_DATA_REF
          .where('userID', isEqualTo: firebaseInstance.currentUser?.uid)
          .get();

      var result = data as QuerySnapshot<
          Map<String, dynamic>>; // Update the state variable if needed
      currentUserName = result.docs.first.data()['fullName'];

      // isLoadingProfile.value = false;
      //return data; // Explicitly return the fetched data
    } catch (e) {
      isLoadingProfile.value = false;
      print('Error in getProfileData: $e');
      // rethrow; // Propagate the exception for higher-level handling
    }
  }

  updateProfileData(String id, String email, String fullName,
      String phoneNumber, String description) async {
    try {
      isLoadingUpdateProfile.value = true;
      await FirebaseServices.USER_DATA_REF.doc(id).update({
        'fullName': fullName,
        'email': email,
        'phoneNumber': phoneNumber,
        'description': description,
      });
      isLoadingUpdateProfile.value = false;
    } catch (e) {
      isLoadingUpdateProfile.value = false;
    }
  }

  Future<bool> signUpwithEmailandPassword(
      {required String email,
      required String password,
      required String type,
      required String fullName,
      required String phoneNumber}) async {
    try {
      isLoading.value = true;
      await firebaseInstance
          .createUserWithEmailAndPassword(email: email, password: password)
          .then(
        (value) async {
          var user = FirebaseAuth.instance.currentUser;
          await FirebaseServices.USER_DATA_REF.doc(user?.uid).set({
            'fullName': fullName,
            'email': email,
            'password': password,
            'phone': phoneNumber,
            'type': type,
            'userCreated': DateTime.now(),
            'userID': user?.uid,
            'fcmtoken': ""
          });
        },
      );
      // await LocationControllers.addLocation("Location1");

      isLoading.value = false;
      return true;
    } on FirebaseAuthException catch (e) {
      isLoading.value = false;
      if (e.code == 'user-not-found') {
        print('NO user found for that email');
      } else {
        if (Get.isSnackbarOpen) {
          Get.back();
        }
        Get.showSnackbar(GetBar(
          message: e.message.toString(),
        ));
      }
      print(e);

      return false;
    }
  }

  Future<bool> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      isLoading.value = true;
      await firebaseInstance.signInWithEmailAndPassword(
          email: email, password: password);
      isLoading.value = false;
      return true;
    } on FirebaseAuthException catch (e) {
      isLoading.value = false;
      if (e.code == 'user-not-found') {
        print('NO user found for that email');
      } else {
        if (Get.isSnackbarOpen) {
          Get.back();
        }
        Get.showSnackbar(GetBar(
          message: e.message.toString(),
        ));
      }
      print(e);

      return false;
    }
  }

  // Send a password reset email
  Future<void> sendPasswordResetEmail(
      String email, BuildContext context) async {
    try {
      isLoading.value = true;
      await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
      isLoading.value = false;
    } on FirebaseAuthException catch (e) {
      isLoading.value = false;
      if (e.code == 'user-not-found') {
        print("No user found for that email.");
        // Display an error message to the user
      } else {
        if (Get.isSnackbarOpen) {
          Get.back(); // This dismisses the currently open SnackBar
        }

        Get.showSnackbar(GetBar(
          message: e.message.toString(),
        ));
      }
    }
  }

  Future<bool> signInWithFacebook() async {
    // Trigger the sign-in flow
    try {
      isLoading.value = true;
      final LoginResult loginResult = await FacebookAuth.instance.login();

      // Create a credential from the access token
      final OAuthCredential facebookAuthCredential =
          FacebookAuthProvider.credential(loginResult.accessToken!.tokenString);

      // Once signed in, return the UserCredential
      var result =
          FirebaseAuth.instance.signInWithCredential(facebookAuthCredential);
      var user = FirebaseAuth.instance.currentUser;
      await FirebaseServices.USER_DATA_REF.doc(user?.uid).set({
        'fullName': facebookAuthCredential.appleFullPersonName?.namePrefix ??
            "", // userCredential.user?.displayName,
        'email': "", // userCredential.user?.email,
        'password': "",
        'phone': "",
        'type': "user",
        'userCreated': DateTime.now(),
        'userID': user?.uid
      });
      isLoading.value = false;
      return true;
    } catch (e) {
      isLoading.value = false;
      return false;
    }
  }

  Future<bool> signInWithGoogle() async {
    try {
      isLoading.value = true;
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) return false;

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final OAuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      UserCredential userCredential =
          await firebaseInstance.signInWithCredential(credential);

      var user = FirebaseAuth.instance.currentUser;
      await FirebaseServices.USER_DATA_REF.doc(user?.uid).set({
        'fullName': userCredential.user?.displayName,
        'email': userCredential.user?.email,
        'password': "",
        'phone': "",
        'type': "user",
        'userCreated': DateTime.now(),
        'userID': user?.uid
      });
      isLoading.value = false;
      return true;
      //userCredential.user;
    } catch (e) {
      print('Error: $e');
      isLoading.value = false;
      return false;
    }
  }
}
