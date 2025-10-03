import 'package:flutter/material.dart';
import 'package:socialmediaapp/screens/main_screen.dart';
import 'package:socialmediaapp/screens/sign_up_screen.dart';
import 'package:socialmediaapp/utils/app_colors.dart';
import 'package:socialmediaapp/utils/common_widget.dart';
import 'package:socialmediaapp/utils/fonts_utils.dart';
import 'package:socialmediaapp/utils/title_text.dart';

class ChangePasswordScreen extends StatefulWidget {
  @override
  _ChangePasswordScreenState createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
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
                        text: 'New password',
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
                    text: 'Create new password',
                    fontFamily: FontUtil.ROBOTO,
                    fontSize: 15,
                    color: Colors.black),
              ),
              buildTextField(
                icon: Icons.lock_outline,
                hintText: '',
              ),
              SizedBox(height: 15),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: TitleText(
                    text: 'Confirm password',
                    fontFamily: FontUtil.ROBOTO,
                    fontSize: 15,
                    color: Colors.black),
              ),
              buildTextField(
                icon: Icons.lock_outline,
                hintText: '',
                isPassword: true,
              ),
              SizedBox(height: 15),
              commonButton(
                "Next",
                () {
                  // Navigator.push(context, MaterialPageRoute(builder: (c) {
                  //     return ChangePasswordScreen();
                  //   }));
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
