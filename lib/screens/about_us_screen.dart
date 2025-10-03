import 'package:flutter/material.dart';
import 'package:socialmediaapp/utils/app_colors.dart';
import 'package:socialmediaapp/utils/common_widget.dart';
import 'package:socialmediaapp/utils/fonts_utils.dart';
import 'package:socialmediaapp/utils/title_text.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Size mediaQuery = MediaQuery.of(context).size;

    return SafeArea(
        child: Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.backGroundColor,
        title: TitleText(
            text: 'About Us',
            fontSize: 22,
            fontFamily: FontUtil.ROBOTO,
            fontWeight: FontWeight.w500),
        centerTitle: true,
        leading: buildBackButton(context),
      ),
      backgroundColor: AppColors.backGroundColor,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25),
        child: ListView(
          children: [
            SizedBox(
              height: mediaQuery.height * 0.05,
            ),
            Container(
              width: 100,
              height: 100,
              child: CircleAvatar(
                backgroundColor: AppColors.colorPrimary,
                child: Padding(
                  padding: const EdgeInsets.all(2.0),
                  child: Image.asset(
                    "assets/images/info.png",
                    color: Colors.white,
                    width: 100,
                    height: 100,
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 20,
            ),
            TitleText(
              text: "Overview",
              fontSize: 20,
              textAlign: TextAlign.center,
              color: AppColors.colorPrimary,
            ),
            SizedBox(
              height: 20,
            ),
            TitleText(
              text:
                  "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.",
              fontSize: 14,
              textAlign: TextAlign.center,
              color: AppColors.greyDark,
            ),
            SizedBox(
              height: 20,
            ),
            TitleText(
              text: "Mission",
              fontSize: 20,
              textAlign: TextAlign.center,
              color: AppColors.colorPrimary,
            ),
            SizedBox(
              height: 20,
            ),
            TitleText(
              text:
                  "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.",
              fontSize: 14,
              textAlign: TextAlign.center,
              color: AppColors.greyDark,
            ),
            SizedBox(
              height: 20,
            ),
          ],
        ),
      ),
    ));
  }
}
