import 'package:flutter/material.dart';
import 'package:socialmediaapp/screens/sign_in_screen.dart';
import 'package:socialmediaapp/screens/sign_up_screen.dart';
import 'package:socialmediaapp/utils/app_colors.dart';
import 'package:socialmediaapp/utils/common_widget.dart';
import 'package:socialmediaapp/utils/title_text.dart';

import '../utils/fonts_utils.dart';

class AuthOptionScreen extends StatelessWidget {
  const AuthOptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Size mediaQuery = MediaQuery.of(context).size;

    return Scaffold(
        backgroundColor: AppColors.backGroundColor,
        body: SafeArea(
          child: SingleChildScrollView(
              child: Column(children: [
            SizedBox(
              height: mediaQuery.height * 0.2,
            ),
            Container(
                margin: EdgeInsets.only(right: mediaQuery.width * 0.08),
                child: Image.asset("assets/images/train.png")),
            SizedBox(
              height: mediaQuery.height * 0.04,
            ),
            TitleText(
              text: "Let’s Connect\nTogether",
              fontSize: 28,
              textAlign: TextAlign.center,
              fontWeight: FontWeight.bold,
              fontFamily: FontUtil.ROBOTO,
            ),
            Container(
              margin: EdgeInsets.all(mediaQuery.width * 0.08),
              child: Column(
                children: [
                  commonButton("Login", () {
                    Navigator.push(context, MaterialPageRoute(builder: (c) {
                      return SignInScreen();
                    }));
                  },
                      fillColor: Colors.white,
                      textColor: Colors.black,
                      isBorder: true),
                  SizedBox(
                    height: mediaQuery.height * 0.02,
                  ),
                  commonButton("Signup", () {
                    Navigator.push(context, MaterialPageRoute(builder: (c) {
                      return SignUpScreen();
                    }));
                  })
                ],
              ),
            )
          ])),
        ));
  }
}
