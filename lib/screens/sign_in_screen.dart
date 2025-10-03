import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:socialmediaapp/screens/forgot_password_screen.dart';
import 'package:socialmediaapp/screens/main_screen.dart';
import 'package:socialmediaapp/screens/sign_up_screen.dart';
import 'package:socialmediaapp/services/notification_services.dart';
import 'package:socialmediaapp/utils/app_colors.dart';
import 'package:socialmediaapp/utils/common_widget.dart';
import 'package:socialmediaapp/utils/fonts_utils.dart';
import 'package:socialmediaapp/utils/title_text.dart';

import '../controllers/auth_controllers.dart';

class SignInScreen extends StatefulWidget {
  @override
  _SignInScreenState createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  AuthControllers authControllers = Get.put(AuthControllers());

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    Size mediaQuery = MediaQuery.of(context).size;
    return Obx(() {
      return Scaffold(
        backgroundColor: AppColors.backGroundColor,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30.0),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  height: mediaQuery.height * 0.12,
                ),
                Image.asset(
                  'assets/images/logo.png',
                  height: 80,
                ),
                SizedBox(height: 10),

                TitleText(
                    text: 'Welcome',
                    fontSize: 24,
                    fontFamily: FontUtil.ROBOTO,
                    fontWeight: FontWeight.bold),

                SizedBox(height: 5),

                TitleText(
                    text: 'Login to account using email or\nsocial networks',
                    textAlign: TextAlign.center,
                    fontFamily: FontUtil.OPENSANS,
                    fontSize: 14,
                    color: Colors.black54),

                SizedBox(height: 30),

                buildTextField(
                    icon: Icons.email_outlined,
                    hintText: 'E-mail',
                    controller: emailController),

                SizedBox(height: 15),

                buildTextField(
                    icon: Icons.lock_outline,
                    hintText: 'Password',
                    isPassword: true,
                    controller: passwordController),
                SizedBox(height: 10),

                Align(
                  alignment: Alignment.centerRight,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (c) {
                        return ForgotPasswordScreen();
                      }));
                    },
                    child: TitleText(
                        text: 'Forgot Password?',
                        //fontSize: 19,
                        color: AppColors.colorPrimary,
                        fontFamily: FontUtil.OPENSANS,
                        fontWeight: FontWeight.w500),
                  ),
                ),
                SizedBox(height: 25),

                commonButton("Login", () async {
                  if (emailController.text.isEmpty ||
                      passwordController.text.isEmpty) {
                    Fluttertoast.showToast(msg: "Fill all field");
                  } else {
                    bool result =
                        await authControllers.signInWithEmailAndPassword(
                            email: emailController.text,
                            password: passwordController.text);

                    if (result) {
                      // Navigator.of(context).pushAndRemoveUntil(
                      //   MaterialPageRoute(builder: (context) {
                      //     return MainScreen();
                      //   }),
                      //   (Route<dynamic> route) => false,
                      // );
                      _showSuccessDialog(context);
                      getTokenAndStore();
                    } else {
                      Fluttertoast.showToast(msg: "Failed to Login!");
                    }
                  }
                }, isLoading: authControllers.isLoading.value),
                SizedBox(height: 20),

                // Or login with text
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                        child:
                            Divider(thickness: 1, color: Colors.grey.shade300)),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child:
                          TitleText(text: 'Or login with', color: Colors.black),
                    ),
                    Expanded(
                        child:
                            Divider(thickness: 1, color: Colors.grey.shade300)),
                  ],
                ),
                SizedBox(height: 20),

                _buildSocialButton(
                  icon: 'assets/images/google_logo.png',
                  text: 'Login with Google',
                ),
                SizedBox(height: 15),

                _buildSocialButton(
                  icon: 'assets/images/fb_logo.png',
                  text: 'Login with Facebook',
                ),
                SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TitleText(
                        text: 'First time here?',
                        fontFamily: FontUtil.OPENSANS,
                        color: Colors.black),
                    TextButton(
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (c) {
                          return SignUpScreen();
                        }));
                      },
                      child: TitleText(
                        fontFamily: FontUtil.OPENSANS,
                        text: 'Signup',
                        color: Colors.teal,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
    });
  }

  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      // barrierDismissible: false,
      builder: (BuildContext context) {
        Future.delayed(Duration(seconds: 2), () {
          Navigator.of(context).pop();
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => MainScreen()),
            (Route<dynamic> route) => false,
          );
        });

        return Dialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 20,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  'assets/images/arrow_right.png',
                  height: 80,
                ),
                TitleText(
                    text: 'Login\nSuccessful',
                    textAlign: TextAlign.center,
                    fontSize: 22,
                    fontFamily: FontUtil.OPENSANS,
                    color: Colors.black),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSocialButton({required String icon, required String text}) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.greyLight,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        minimumSize: Size(double.infinity, 50),
      ),
      onPressed: () {},
      icon: Image.asset(icon, height: 24),
      label: TitleText(
        text: text,
        fontFamily: FontUtil.ROBOTO,
        fontSize: 16,
        color: Colors.black,
      ),
    );
  }
}
