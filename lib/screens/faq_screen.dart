import 'package:flutter/material.dart';
import 'package:socialmediaapp/utils/app_colors.dart';
import 'package:socialmediaapp/utils/common_widget.dart';
import 'package:socialmediaapp/utils/fonts_utils.dart';
import 'package:socialmediaapp/utils/title_text.dart';

class ContactSupport extends StatelessWidget {
  const ContactSupport({super.key});

  @override
  Widget build(BuildContext context) {
    Size mediaQuery = MediaQuery.of(context).size;

    return SafeArea(
        child: Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.backGroundColor,
        title: TitleText(
            text: 'FAQs',
            fontSize: 22,
            fontFamily: FontUtil.ROBOTO,
            fontWeight: FontWeight.w500),
        centerTitle: true,
        // leading:
        //     IconButton(icon: Icon(Icons.keyboard_arrow_left), onPressed: () {}),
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
                    "assets/images/faq_large.png",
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
              text: "Your name",
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
            SizedBox(
              height: 4,
            ),
            commonTextField(""),
            SizedBox(
              height: 15,
            ),
            TitleText(
              text: "Email",
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
            SizedBox(
              height: 4,
            ),
            commonTextField(""),
            SizedBox(
              height: 15,
            ),
            TitleText(
              text: "Phone number",
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
            SizedBox(
              height: 4,
            ),
            commonTextField(""),
            SizedBox(
              height: 15,
            ),
            TitleText(
              text: "Problem Description",
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
            SizedBox(
              height: 4,
            ),
            commonTextField("", maxlines: 3),
            SizedBox(
              height: 25,
            ),
            commonButton("Submit", () {}, circularRadius: 15)
          ],
        ),
      ),
    ));
  }
}

class FaqScreen extends StatefulWidget {
  const FaqScreen({super.key});

  @override
  State<FaqScreen> createState() => _FaqScreenState();
}

class _FaqScreenState extends State<FaqScreen> {
  bool q1 = true;
  bool q2 = false;
  @override
  Widget build(BuildContext context) {
    Size mediaQuery = MediaQuery.of(context).size;

    return SafeArea(
        child: Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.backGroundColor,
        title: TitleText(
            text: 'FAQs',
            fontSize: 22,
            fontFamily: FontUtil.ROBOTO,
            fontWeight: FontWeight.w500),
        centerTitle: true,
        // leading:
        //     IconButton(icon: Icon(Icons.keyboard_arrow_left), onPressed: () {}),
      ),
      backgroundColor: AppColors.backGroundColor,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25),
        child: Column(
          children: [
            Expanded(
              child: ListView(
                children: [
                  SizedBox(
                    height: mediaQuery.height * 0.05,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TitleText(
                        text: "How do I post a connection?",
                        fontSize: 18,
                        fontFamily: FontUtil.ROBOTO,
                        fontWeight: FontWeight.w700,
                      ),
                      GestureDetector(
                          child: Icon(q1 ? Icons.remove : Icons.add),
                          onTap: () {
                            setState(() {
                              q1 = !q1;
                            });
                          })
                    ],
                  ),
                  SizedBox(
                    height: 12,
                  ),
                  if (q1)
                    TitleText(
                      text:
                          "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.",
                      fontSize: 13,
                      fontWeight: FontWeight.w300,
                      fontFamily: FontUtil.OPENSANS,
                      //    color: AppColors.greyDark,
                    ),
                  SizedBox(
                    height: 15,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TitleText(
                        text: "What happens if I confirm a match?",
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        fontFamily: FontUtil.ROBOTO,
                      ),
                      GestureDetector(
                          child: Icon(q2 ? Icons.remove : Icons.add),
                          onTap: () {
                            setState(() {
                              q2 = !q2;
                            });
                          })
                    ],
                  ),
                  SizedBox(
                    height: 12,
                  ),
                  if (q2)
                    TitleText(
                      text:
                          "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.",
                      fontSize: 13,
                      fontWeight: FontWeight.w300,
                      //   color: AppColors.greyDark,
                      fontFamily: FontUtil.OPENSANS,
                    ),
                  SizedBox(
                    height: 25,
                  ),
                ],
              ),
            ),
            commonButton("Contact Support", () {
              Navigator.push(context, MaterialPageRoute(builder: (c) {
                return ContactSupport();
              }));
            }, circularRadius: 15),
            SizedBox(
              height: 25,
            ),
          ],
        ),
      ),
    ));
  }
}
