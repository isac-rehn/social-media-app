// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:socialmediaapp/controllers/chat_controller.dart';

import 'package:socialmediaapp/models/post_model.dart';
import 'package:socialmediaapp/screens/comments_screen.dart';
import 'package:socialmediaapp/utils/app_colors.dart';
import 'package:socialmediaapp/utils/app_constant.dart';
import 'package:socialmediaapp/utils/common_widget.dart';
import 'package:socialmediaapp/utils/fonts_utils.dart';
import 'package:socialmediaapp/utils/title_text.dart';

import '../controllers/post_controller.dart';

class PostDetailScreen extends StatefulWidget {
  PostModel postModel;
  PostDetailScreen({
    Key? key,
    required this.postModel,
  }) : super(key: key);

  @override
  State<PostDetailScreen> createState() => _PostDetailScreenState();
}

class _PostDetailScreenState extends State<PostDetailScreen> {
  PostController postController = Get.put(PostController());
  ChatController chatController = Get.put(ChatController());

  @override
  Widget build(BuildContext context) {
    return SafeArea(child: Obx(() {
      return Scaffold(
        backgroundColor: AppColors.backGroundColor,
        body: Container(
          margin: EdgeInsets.all(12),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (widget.postModel.imageUrl.isNotEmpty)
                  Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          widget.postModel.imageUrl,
                          width: double.infinity,
                          height: 250,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Positioned(
                        top: 30,
                        left: 16,
                        child: GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: CircleAvatar(
                            backgroundColor: Colors.white,
                            child: Icon(Icons.arrow_back, color: Colors.black),
                          ),
                        ),
                      ),
                    ],
                  ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        // color: Colors.amber,
                        // margin: EdgeInsets.only(right: 10),
                        child: Stack(
                          children: [
                            Center(
                                child: Image.asset(
                                    "assets/images/user_online_ring.png")),
                            Container(
                              margin: EdgeInsets.all(3),
                              child: Center(
                                child: CircleAvatar(
                                  radius: 35,
                                  backgroundColor: Colors.grey[300],
                                  backgroundImage:
                                      NetworkImage(AppConstant.person1ImageURL),
                                  child: null,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TitleText(
                              text: widget.postModel.userName,
                              fontWeight: FontWeight.bold,
                              fontSize: 18),
                          TitleText(
                              text: widget.postModel.userName,
                              color: Colors.grey),
                        ],
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: TitleText(
                    text: widget.postModel.description,
                    fontSize: 14,
                    fontFamily: FontUtil.OPENSANS,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TitleText(
                          text: 'Transit\nSystem',
                          fontFamily: FontUtil.ROBOTO,
                          fontWeight: FontWeight.bold),
                      TitleText(
                          text: 'Route',
                          fontFamily: FontUtil.ROBOTO,
                          fontWeight: FontWeight.bold),
                      TitleText(
                          text: 'Time',
                          fontFamily: FontUtil.ROBOTO,
                          fontWeight: FontWeight.bold)
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TitleText(
                        text: widget.postModel.transitType,
                        fontFamily: FontUtil.OPENSANS,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          TitleText(
                              text: widget.postModel.route,
                              fontFamily: FontUtil.OPENSANS),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          TitleText(
                              text: '06:30 PM', fontFamily: FontUtil.OPENSANS),
                          TitleText(
                              text: '1/8/2025', fontFamily: FontUtil.OPENSANS),
                        ],
                      ),
                    ],
                  ),
                ),
                Divider(thickness: 1, color: Colors.grey[300]),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () async {
                          await postController.likePost2(widget.postModel);
                          setState(() {});
                        },
                        child: Row(
                          children: [
                            Icon(Icons.thumb_up_alt, color: Colors.blue),
                            //SizedBox(width: 5),
                            TitleText(
                                text: '${widget.postModel.likesCount} Like',
                                fontFamily: FontUtil.OPENSANS),
                          ],
                        ),
                      ),
                      //
                      GestureDetector(
                        onTap: () {
                          Navigator.push(context,
                              MaterialPageRoute(builder: (c) {
                            return CommentsScreen(
                              postId: widget.postModel.postId,
                            );
                          }));
                        },
                        child: Row(
                          children: [
                            Image.asset("assets/images/comments_icon.png"),
                            SizedBox(width: 5),
                            TitleText(
                                text:
                                    '${widget.postModel.commentsCount} Comments',
                                fontFamily: FontUtil.OPENSANS),
                          ],
                        ),
                      ),

                      // Spacer(),
                      // Image.asset("assets/images/report_icon.png"),
                      // TitleText(text: ' Report', fontFamily: FontUtil.OPENSANS),

                      GestureDetector(
                        onTap: () {
                          //Fluttertoast.showToast(msg: msg)
                          postController.toggleBookmark(widget.postModel.postId,
                              !widget.postModel.isbookMarked);
                          setState(() {
                            widget.postModel.isbookMarked =
                                !widget.postModel.isbookMarked;
                          });
                        },
                        child: Icon(
                          widget.postModel.isbookMarked
                              ? Icons.bookmark
                              : Icons.bookmark_outline,
                        ),
                      ),
                    ],
                  ),
                ),
                // Padding(
                //     padding: const EdgeInsets.all(16.0),
                //     child: commonTextField("Write Comments...",
                //         suffix: Image.asset("assets/images/send_icon.png"))
                //     // TextField(
                //     //   decoration: InputDecoration(
                //     //     hintText: 'Write Comments...',
                //     //     border: OutlineInputBorder(
                //     //         borderRadius: BorderRadius.circular(30)),
                //     //     suffixIcon: Image.asset("assets/images/send_icon.png"),
                //     //   ),
                //     // ),
                //     ),
                SizedBox(
                  height: 20,
                ),
                if (widget.postModel.userId !=
                    FirebaseAuth.instance.currentUser!.uid)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: commonButton("Respond", () {
                      chatController.sendRequest(
                          widget.postModel.postId, widget.postModel.userId);
                    },
                        circularRadius: 12,
                        isSmall: true,
                        isLoading: chatController.isLoading.value),
                  ),

                chatController.isLoading.value ? SizedBox() : SizedBox()
              ],
            ),
          ),
        ),
      );
    }));
  }
}
