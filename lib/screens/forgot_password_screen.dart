import 'package:flutter/material.dart';
import 'package:socialmediaapp/screens/change_password_screen.dart';
import 'package:socialmediaapp/screens/main_screen.dart';
import 'package:socialmediaapp/screens/sign_up_screen.dart';
import 'package:socialmediaapp/utils/app_colors.dart';
import 'package:socialmediaapp/utils/common_widget.dart';
import 'package:socialmediaapp/utils/fonts_utils.dart';
import 'package:socialmediaapp/utils/title_text.dart';

class ForgotPasswordScreen extends StatefulWidget {
  @override
  _ForgotPasswordScreenState createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  @override
  Widget build(BuildContext context) {
    Size mediaQuery = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30.0),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: mediaQuery.height * 0.12,
              ),
              Container(
                width: mediaQuery.width,
                child: Column(
                  children: [
                    Image.asset(
                      'assets/images/logo.png',
                      height: 80,
                    ),
                    SizedBox(height: 10),
                    TitleText(
                        text: 'Forgot password',
                        fontSize: 24,
                        fontFamily: FontUtil.ROBOTO,
                        fontWeight: FontWeight.bold),
                    SizedBox(height: 5),
                    TitleText(
                        text:
                            'Login to account using email or\nsocial networks',
                        textAlign: TextAlign.center,
                        fontFamily: FontUtil.OPENSANS,
                        fontSize: 14,
                        color: Colors.black54),
                    SizedBox(height: 30),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: TitleText(
                    text: 'Write e-mail',
                    fontFamily: FontUtil.ROBOTO,
                    fontSize: 15,
                    color: Colors.black),
              ),
              buildTextField(
                icon: Icons.email_outlined,
                hintText: '',
              ),
              SizedBox(height: 15),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: TitleText(
                    text: 'Enter 6 digit code',
                    fontFamily: FontUtil.ROBOTO,
                    fontSize: 15,
                    color: Colors.black),
              ),
              buildTextField(
                  icon: Icons.lock_outline,
                  hintText: '',
                  isPassword: true,
                  suffix: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Send Code  "),
                    ],
                  )),
              SizedBox(height: 15),
              commonButton(
                "Next",
                () {
                  Navigator.push(context, MaterialPageRoute(builder: (c) {
                    return ChangePasswordScreen();
                  }));
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
