import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:socialmediaapp/screens/sign_in_screen.dart';
import 'package:socialmediaapp/utils/app_colors.dart';
import 'package:socialmediaapp/utils/common_widget.dart';
import 'package:socialmediaapp/utils/fonts_utils.dart';
import 'package:socialmediaapp/utils/title_text.dart';

import '../controllers/auth_controllers.dart';

class SignUpScreen extends StatefulWidget {
  @override
  _SignUpScreenState createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  bool isAdminSelected = true;
  bool rememberPassword = false;
  bool agreeToTerms = false;
  AuthControllers authControllers = Get.put(AuthControllers());

  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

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
                    text: 'Create New Account',
                    fontSize: 24,
                    fontFamily: FontUtil.ROBOTO,
                    fontWeight: FontWeight.bold),

                SizedBox(height: 5),

                TitleText(
                    text:
                        'Looks like you don’t have an account\nor connect with social networks',
                    textAlign: TextAlign.center,
                    fontFamily: FontUtil.OPENSANS,
                    fontSize: 14,
                    color: Colors.black54),

                SizedBox(height: 30),
                buildTextField(
                    icon: Icons.person_2_outlined,
                    hintText: 'Name',
                    controller: nameController),

                SizedBox(height: 15),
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

                buildTextField(
                    icon: Icons.lock_outline,
                    hintText: 'Confirm Password',
                    isPassword: true,
                    controller: confirmPasswordController),
                SizedBox(height: 15),

                // Align(
                //   alignment: Alignment.centerRight,
                //   child: TitleText(
                //       text: 'Forgot Password?',
                //       //fontSize: 19,
                //       color: AppColors.colorPrimary,
                //       fontFamily: FontUtil.OPENSANS,
                //       fontWeight: FontWeight.w500),
                // ),
                // SizedBox(height: 25),

                commonButton("Sign Up", () async {
                  if (nameController.text.isEmpty ||
                      emailController.text.isEmpty ||
                      confirmPasswordController.text.isEmpty ||
                      passwordController.text.isEmpty) {
                    Fluttertoast.showToast(msg: "Fill all field");
                  } else if (passwordController.text !=
                      confirmPasswordController.text) {
                    Fluttertoast.showToast(msg: "Passwords do not match");
                  } else {
                    bool result =
                        await authControllers.signUpwithEmailandPassword(
                            email: emailController.text,
                            password: passwordController.text,
                            type: "user",
                            fullName: nameController.text,
                            phoneNumber: "");

                    if (result) {
                      Fluttertoast.showToast(
                          msg: "Account Created Sucessfully");
                      Navigator.of(context).pushReplacement(
                          MaterialPageRoute(builder: (context) {
                        return SignInScreen();
                      }));
                    } else {
                      Fluttertoast.showToast(msg: "Failed to create account!");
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
                        text: 'Already have an account? ',
                        fontFamily: FontUtil.OPENSANS,
                        color: Colors.black),
                    TextButton(
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (c) {
                          return SignInScreen();
                        }));
                      },
                      child: TitleText(
                        fontFamily: FontUtil.OPENSANS,
                        text: 'Login',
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
      icon: Image.asset(icon, height: 24), // Replace with correct icon path
      label: TitleText(
        text: text,
        fontFamily: FontUtil.ROBOTO,
        fontSize: 16,
        color: Colors.black,
      ),
    );
  }
}
