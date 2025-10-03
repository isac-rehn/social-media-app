import 'package:flutter/material.dart';
import 'package:socialmediaapp/controllers/auth_controllers.dart';
import 'package:socialmediaapp/screens/about_us_screen.dart';
import 'package:socialmediaapp/screens/change_password_screen.dart';
import 'package:socialmediaapp/screens/faq_screen.dart';
import 'package:socialmediaapp/screens/notification_screen.dart';
import 'package:socialmediaapp/screens/saved_post.dart';
import 'package:socialmediaapp/screens/search_result.dart';
import 'package:socialmediaapp/screens/sign_in_screen.dart';
import 'package:socialmediaapp/screens/sign_up_screen.dart';
import 'package:socialmediaapp/screens/terms_screen.dart';
import 'package:socialmediaapp/screens/verification.dart';
import 'package:socialmediaapp/utils/app_colors.dart';
import 'package:socialmediaapp/utils/app_constant.dart';
import 'package:socialmediaapp/utils/fonts_utils.dart';
import 'package:socialmediaapp/utils/title_text.dart';

class DrawerScreen extends StatefulWidget {
  @override
  State<DrawerScreen> createState() => _DrawerScreenState();
}

class _DrawerScreenState extends State<DrawerScreen> {
  bool pushAlert = true;
  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.colorPrimary,
      child: ListView(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TitleText(
                  text: "Push alerts on E-mail",
                  fontSize: 13,
                  color: Colors.white,
                  fontFamily: FontUtil.ROBOTO,
                  fontWeight: FontWeight.w500),
              SizedBox(
                width: 10,
              ),
              SizedBox(
                width: 40,
                height: 30,
                child: FittedBox(
                  fit: BoxFit.fill,
                  child: Switch(
                    activeColor: Colors.orange,
                    value: pushAlert,
                    onChanged: (bool value1) {
                      setState(() {
                        pushAlert = value1;
                      });
                    },
                  ),
                ),
              ),
              SizedBox(
                width: 10,
              ),
              Image.asset("assets/images/notification1.png"),
              SizedBox(
                width: 10,
              ),
            ],
          ),
          SizedBox(
            height: 20,
          ),
          ListTile(
            leading: CircleAvatar(
              radius: 25,
              backgroundColor: Colors.grey[300],
              backgroundImage: NetworkImage(AppConstant.person1ImageURL),
              child: null,
            ),
            title: TitleText(
                text: AuthControllers.currentUserName,
                fontSize: 14,
                color: Colors.white,
                fontFamily: FontUtil.ROBOTO,
                fontWeight: FontWeight.w600),
            subtitle: TitleText(
                text: "User",
                // overflow: TextOverflow.ellipsis,
                maxLines: 1,
                fontSize: 12,
                color: Colors.white),
          ),
          SizedBox(
            height: 10,
          ),
          Container(
            margin: EdgeInsets.only(
              left: 15,
              right: 30,
            ),
            decoration: BoxDecoration(
                color: Colors.white, borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: Image.asset("assets/images/settings.png"),
              title: TitleText(
                text: 'Dashboard',
                fontWeight: FontWeight.w700,
                color: AppColors.darkOrange,
                fontSize: 16,
              ),
              onTap: () {
                Navigator.pop(context);
              },
            ),
          ),
          Container(
            margin: EdgeInsets.only(
              left: 15,
              right: 30,
            ),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: Image.asset("assets/images/notification1.png"),
              title: TitleText(
                text: 'Notification',
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 16,
              ),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (c) {
                  return NotificationScreen();
                }));
              },
            ),
          ),
          Container(
            margin: EdgeInsets.only(
              left: 15,
              right: 30,
            ),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: Image.asset("assets/images/signal_bars.png"),
              title: TitleText(
                text: 'Search Result',
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 16,
              ),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (c) {
                  return SearchResult();
                }));
              },
            ),
          ),
          Container(
            margin: EdgeInsets.only(
              left: 15,
              right: 30,
            ),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: Image.asset("assets/images/verification_pending.png"),
              title: TitleText(
                text: 'Verification',
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 16,
              ),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (c) {
                  return VerificationScreen();
                }));
              },
            ),
          ),
          Container(
            margin: EdgeInsets.only(
              left: 15,
              right: 30,
            ),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: Image.asset("assets/images/saved_post.png"),
              title: TitleText(
                text: 'Saved Post',
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 16,
              ),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (c) {
                  return SavedPost();
                }));
              },
            ),
          ),
          Container(
            margin: EdgeInsets.only(
              left: 15,
              right: 30,
            ),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: Image.asset("assets/images/faq.png"),
              title: TitleText(
                text: 'Help/FAQ',
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 16,
              ),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (c) {
                  return FaqScreen();
                }));
              },
            ),
          ),
          Container(
            margin: EdgeInsets.only(
              left: 15,
              right: 30,
            ),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: Image.asset("assets/images/lock_outline.png"),
              title: TitleText(
                text: 'Change Password',
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 16,
              ),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (c) {
                  return ChangePasswordScreen();
                }));
              },
            ),
          ),
          Container(
            margin: EdgeInsets.only(
              left: 15,
              right: 30,
            ),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: Image.asset("assets/images/user_cross.png"),
              title: TitleText(
                text: 'Account Delete',
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 16,
              ),
              onTap: () {
                showDeleteSuccessDialog(context);
              },
            ),
          ),
          Container(
            margin: EdgeInsets.only(
              left: 15,
              right: 30,
            ),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: Image.asset("assets/images/terms_condition.png"),
              title: TitleText(
                text: 'Terms of Service',
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 16,
              ),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (c) {
                  return TermsScreen();
                }));
              },
            ),
          ),
          Container(
            margin: EdgeInsets.only(
              left: 15,
              right: 30,
            ),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: Image.asset("assets/images/privacy_policy.png"),
              title: TitleText(
                text: 'Privacy Policy',
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 16,
              ),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (c) {
                  return AboutUsScreen();
                }));
              },
            ),
          ),
          Container(
            margin: EdgeInsets.only(
              left: 15,
              right: 30,
            ),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: Image.asset("assets/images/upload.png"),
              title: TitleText(
                text: 'Logout',
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 16,
              ),
              onTap: () {
                Navigator.pushReplacement(context,
                    MaterialPageRoute(builder: (c) {
                  return SignInScreen();
                }));
              },
            ),
          ),
        ],
      ),
    );
  }

  void showDeleteSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      // barrierDismissible: false,
      builder: (BuildContext context) {
        // Future.delayed(Duration(seconds: 2), () {
        //   Navigator.of(context).pop();
        // });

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
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Stack(
                  children: [
                    Center(
                      child: Image.asset(
                        'assets/images/shield.png',
                        height: 80,
                      ),
                    ),
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 25),
                        child: Image.asset(
                          'assets/images/user_cross.png',
                          //   height: 80,
                        ),
                      ),
                    ),
                  ],
                ),
                TitleText(
                    text: 'Deleted',
                    textAlign: TextAlign.center,
                    fontSize: 24,
                    fontFamily: FontUtil.ROBOTO,
                    fontWeight: FontWeight.w600,
                    color: Colors.black),
                SizedBox(
                  height: 13,
                ),
                TitleText(
                    text: 'Your Account is Deleted\npermanently.',
                    fontWeight: FontWeight.w500,
                    textAlign: TextAlign.center,
                    fontSize: 15,
                    fontFamily: FontUtil.ROBOTO,
                    color: Colors.black),
                SizedBox(
                  height: 10,
                ),
                TitleText(
                    text: 'Subscribe Our Newsletter',
                    fontWeight: FontWeight.w700,
                    textAlign: TextAlign.center,
                    fontSize: 16,
                    fontFamily: FontUtil.ROBOTO,
                    decoration: TextDecoration.underline,
                    decorationColor: AppColors.colorPrimary,
                    color: AppColors.colorPrimary),
                SizedBox(
                  height: 6,
                ),
                GestureDetector(
                  onTap: () {},
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    margin: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.colorPrimary,
                      borderRadius: BorderRadius.circular(35),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Expanded(
                        //   child: T(
                        //     decoration: InputDecoration(
                        //       hintStyle: TextStyle(color: AppColors.greyDark),
                        //       hintText: "Type a message...",
                        //       border: InputBorder.none,
                        //     ),
                        //   ),
                        // ),
                        TitleText(
                            text: 'Create New Account   ',
                            fontWeight: FontWeight.w500,
                            textAlign: TextAlign.center,
                            fontSize: 16,
                            fontFamily: FontUtil.ROBOTO,
                            color: Colors.white),
                        CircleAvatar(
                          backgroundColor: Colors.white,
                          child: Padding(
                            padding: const EdgeInsets.all(2.0),
                            child: IconButton(
                              icon: Icon(
                                Icons.arrow_forward,
                                color: AppColors.colorPrimary,
                              ),
                              onPressed: () {
                                Navigator.pushReplacement(context,
                                    MaterialPageRoute(builder: (c) {
                                  return SignUpScreen();
                                }));
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: 16,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
