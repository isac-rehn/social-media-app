import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:socialmediaapp/controllers/post_controller.dart';
import 'package:socialmediaapp/models/%20%20comment_model.dart';
import 'package:socialmediaapp/utils/app_colors.dart';
import 'package:socialmediaapp/utils/app_constant.dart';
import 'package:socialmediaapp/utils/common_widget.dart';
import 'package:socialmediaapp/utils/fonts_utils.dart';
import 'package:socialmediaapp/utils/title_text.dart';

class CommentsScreen extends StatelessWidget {
  CommentsScreen({super.key, required this.postId});
  String postId;
  PostController postController = Get.put(PostController());

  @override
  Widget build(BuildContext context) {
    final List<Comment> comments = [
      Comment(
        name: "Samera",
        username: "@Samera123",
        time: "06:30 PM",
        text:
            "😍😁🥰 Lorem Ipsum Is Simply Dummy Text Of The Printing And Typesetting Industry.",
        avatar: "https://randomuser.me/api/portraits/women/1.jpg",
      ),
      Comment(
        name: "Jhon",
        username: "@Johnes69",
        time: "1 day ago",
        text:
            "Lorem Ipsum Is Simply Dummy Text Of The Printing And Typesetting Industry.",
        avatar: "https://randomuser.me/api/portraits/men/2.jpg",
      ),
      Comment(
        name: "Bashir",
        username: "@Bashira123",
        time: "1 day ago",
        text:
            "Lorem Ipsum Is Simply Dummy Text Of The Printing And Typesetting Industry.",
        avatar: "https://randomuser.me/api/portraits/men/3.jpg",
      ),
      Comment(
        name: "Samera",
        username: "@Samera123",
        time: "1 day ago",
        text:
            "Lorem Ipsum Is Simply Dummy Text Of The Printing And Typesetting Industry.",
        avatar: "https://randomuser.me/api/portraits/men/4.jpg",
      ),
    ];

    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.backGroundColor,
        centerTitle: true,
        title: TitleText(
            text: "Comments",
            fontSize: 22,
            fontFamily: FontUtil.ROBOTO,
            fontWeight: FontWeight.w500),
        leading: const BackButton(),
      ),
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: StreamBuilder<List<CommentModel>>(
                stream: postController
                    .getComments(postId), // Get real-time comments
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(child: CircularProgressIndicator());
                  }
                  if (snapshot.hasError) {
                    return Center(child: Text('Error loading comments'));
                  }
                  if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return Center(child: Text('No comments yet.'));
                  }

                  List<CommentModel> comments = snapshot.data!;

                  return ListView.builder(
                    itemCount: comments.length,
                    itemBuilder: (context, index) {
                      CommentModel comment = comments[index];
                      return CommentCard(comment: comment);
                    },
                  );
                },
              ),
            ),
          ),
          CommentInputField(
            onSubmit: (v) {
              postController.addComment(postId, v);
            },
          ),
        ],
      ),
    );
  }
}

class Comment {
  final String name;
  final String username;
  final String time;
  final String text;
  final String avatar;

  Comment({
    required this.name,
    required this.username,
    required this.time,
    required this.text,
    required this.avatar,
  });
}

class CommentCard extends StatelessWidget {
  final CommentModel comment;

  const CommentCard({super.key, required this.comment});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 50,
                height: 50,
                // color: Colors.amber,
                // margin: EdgeInsets.only(right: 10),
                child: Stack(
                  children: [
                    Center(
                        child:
                            Image.asset("assets/images/user_online_ring.png")),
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
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TitleText(
                      text: comment.userName,
                      fontFamily: FontUtil.ROBOTO,
                      fontWeight: FontWeight.w500),
                  TitleText(
                      text: comment.userName,
                      color: Colors.grey[600],
                      fontFamily: FontUtil.ROBOTO,
                      fontSize: 12),
                ],
              ),
              const Spacer(),
              TitleText(
                  text: "Now",
                  fontFamily: FontUtil.ROBOTO,
                  color: Colors.grey[600],
                  fontSize: 12),
            ],
          ),
          const SizedBox(height: 5),
          Container(
            padding: const EdgeInsets.all(10),
            //  margin: const EdgeInsets.only(left: 45),
            decoration: BoxDecoration(
              color: Colors.white10,
              borderRadius: BorderRadius.circular(10),
            ),
            child: TitleText(
                text: comment.text,
                fontSize: 13,
                fontWeight: FontWeight.w400,
                fontFamily: FontUtil.OPENSANS),
          ),
        ],
      ),
    );
  }
}

class CommentInputField extends StatefulWidget {
  CommentInputField({super.key, this.onSubmit});
  Function? onSubmit;

  @override
  State<CommentInputField> createState() => _CommentInputFieldState();
}

class _CommentInputFieldState extends State<CommentInputField> {
  bool isEditing = false;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      // decoration: BoxDecoration(
      //   color: Colors.white,
      //   border: Border(top: BorderSide(color: Colors.grey[300]!)),
      // ),
      child: Row(
        children: [
          Expanded(
              child: commonTextField("Write Comments...",
                  suffix: Image.asset(
                    "assets/images/send_icon.png",
                    color: isEditing ? Colors.green : Colors.grey,
                  ),
                  // decoration: InputDecoration(
                  //   hintText: "",
                  //   border: InputBorder.none,
                  // ),
                  onSubmit: (v) {
            if (widget.onSubmit != null) {
              widget.onSubmit!(v);
            }
          }, onChange: (String v) {
            if (v.isEmpty) {
              setState(() {
                isEditing = false;
              });
            } else {
              setState(() {
                isEditing = true;
              });
            }
          })),
        ],
      ),
    );
  }
}
