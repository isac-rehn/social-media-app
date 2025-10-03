// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:socialmediaapp/models/messages_model.dart';
import 'package:socialmediaapp/screens/profile_dashboard.dart';

import 'package:socialmediaapp/services/firebase_services.dart';
import 'package:socialmediaapp/utils/app_colors.dart';
import 'package:socialmediaapp/utils/app_constant.dart';
import 'package:socialmediaapp/utils/fonts_utils.dart';
import 'package:socialmediaapp/utils/title_text.dart';

import '../controllers/chat_controller.dart';

class ChatScreen extends StatefulWidget {
  final String chatId;

  ChatScreen({super.key, required this.chatId});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  ChatController chatController = Get.put(ChatController());

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      chatController.getUserName(widget.chatId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // appBar: AppBar(
      //   backgroundColor: Colors.white,
      //   elevation: 0,
      //   leading: IconButton(
      //     icon: Icon(Icons.keyboard_arrow_left, color: Colors.black),
      //     onPressed: () {
      //       Navigator.pop(context);
      //     },
      //   ),
      //   title:
      // Row(
      //     children: [
      //       Container(
      //         width: 40,
      //         height: 40,
      //         // color: Colors.amber,
      //         // margin: EdgeInsets.only(right: 10),
      //         child: Stack(
      //           children: [
      //             Center(
      //                 child: Image.asset("assets/images/user_online_ring.png")),
      //             Container(
      //               margin: EdgeInsets.all(3),
      //               child: Center(
      //                 child: CircleAvatar(
      //                   radius: 35,
      //                   backgroundColor: Colors.grey[300],
      //                   backgroundImage:
      //                       NetworkImage(AppConstant.person1ImageURL),
      //                   child: null,
      //                 ),
      //               ),
      //             ),
      //           ],
      //         ),
      //       ),
      //       SizedBox(width: 10),
      //       Column(
      //         crossAxisAlignment: CrossAxisAlignment.start,
      //         children: [
      //           Obx(() {
      //             return TitleText(
      //                 text: chatController.otherUserName.value,
      //                 color: Colors.black,
      //                 fontSize: 18,
      //                 fontFamily: FontUtil.ROBOTO,
      //                 fontWeight: FontWeight.w600);
      //           }),
      //           TitleText(
      //               text: "online",
      //               fontFamily: FontUtil.OPENSANS,
      //               color: Colors.green,
      //               fontSize: 14),
      //         ],
      //       ),
      //     ],
      //   ),
      //   actions: [
      //     Icon(Icons.more_vert, color: Colors.black),
      //     SizedBox(width: 10),
      //   ],
      // ),

      body: SafeArea(
        child: Column(
          children: [
            Row(
              children: [
                IconButton(
                  icon: Icon(Icons.keyboard_arrow_left, color: Colors.black),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
                Container(
                  width: 40,
                  height: 40,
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
                    Obx(() {
                      return TitleText(
                          text: chatController.otherUserName.value,
                          color: Colors.black,
                          fontSize: 18,
                          fontFamily: FontUtil.ROBOTO,
                          fontWeight: FontWeight.w600);
                    }),
                    TitleText(
                        text: "online",
                        fontFamily: FontUtil.OPENSANS,
                        color: Colors.green,
                        fontSize: 14),
                  ],
                ),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      PopupMenuButton<String>(
                        onSelected: (value) {
                          if (value == 'profile') {
                            // Navigator.push(context,
                            //     MaterialPageRoute(builder: (c) {
                            //   return ProfileDashboardScreen(
                            //       chatController.otherUserID.value);
                            // }));
                          }
                        },
                        itemBuilder: (BuildContext context) {
                          return [
                            PopupMenuItem(
                              value: 'profile',
                              child: Text('Profile'),
                            ),
                          ];
                        },
                      ),
                    ],
                  ),
                )
              ],
            ),
            Expanded(
              child: StreamBuilder<DocumentSnapshot>(
                stream: FirebaseServices.CHATS_DATA_REF
                    .doc(widget.chatId)
                    .snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(child: CircularProgressIndicator());
                  }
                  if (!snapshot.hasData || snapshot.data == null) {
                    return Center(child: Text("No messages"));
                  }

                  var chatData = snapshot.data!.data() as Map<String, dynamic>;
                  List<dynamic> messages = chatData['messages'] ?? [];

                  return ListView.builder(
                    padding: EdgeInsets.all(20),
                    // reverse: true,
                    itemCount: messages.length,
                    itemBuilder: (context, index) {
                      var message = messages[index];
                      bool isMe = message['senderId'] ==
                          FirebaseAuth.instance.currentUser!.uid;
                      print(message);
                      return isMe
                          ? SentMessage(text: message['text'], time: "")
                          : ReceivedMessage(text: message['text'], time: "");
                      // Align(
                      //   alignment:
                      //       isMe ? Alignment.centerRight : Alignment.centerLeft,
                      //   child: Container(
                      //     margin:
                      //         EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                      //     padding: EdgeInsets.all(10),
                      //     decoration: BoxDecoration(
                      //       color: isMe ? Colors.blue[300] : Colors.grey[300],
                      //       borderRadius: BorderRadius.circular(10),
                      //     ),
                      //     child: Text(message['text']),
                      //   ),
                      // );
                    },
                  );
                },
              ),

              //  ListView(
              //   padding: EdgeInsets.all(20),
              //   children: [
              //     ReceivedMessage(text: "Lorum ipsum dolor", time: "04:25 PM"),
              //     ReceivedMessage(
              //         text:
              //             "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed diam nonummy nibh euismod tincidunt ut laoreet dolore magna.",
              //         time: "04:25 PM"),
              //     ReceivedMessage(text: "Lorum ipsum dolor", time: "04:25 PM"),
              //     SentMessage(text: "Lorem ipsum", time: "04:30 PM"),
              //     SentMessage(text: "Lorem ipsum", time: "04:30 PM"),
              //     SentMessage(
              //         text: "Lorem ipsum dolor sit amet,", time: "04:30 PM"),
              //   ],
              // ),
            ),
            ChatInputField(
              onSent: (msg) {
                chatController.sendMessage(
                    widget.chatId,
                    MessageModel(
                        senderId: FirebaseAuth.instance.currentUser!.uid,
                        text: msg,
                        timestamp: Timestamp.now()));
              },
            ),
          ],
        ),
      ),
    );
  }
}

class SentMessage extends StatelessWidget {
  final String text;
  final String time;

  SentMessage({required this.text, required this.time});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: Container(
            margin: EdgeInsets.symmetric(vertical: 5),
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.colorPrimary,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(15),
                //topRight: Radius.circular(15),
                bottomLeft: Radius.circular(15),
                bottomRight: Radius.circular(15),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                TitleText(
                  text: text,
                  color: Colors.white,
                  fontSize: 14,
                  fontFamily: FontUtil.OPENSANS,
                ),
                SizedBox(height: 5),
              ],
            ),
          ),
        ),
        TitleText(text: time, color: Colors.black, fontSize: 12),
      ],
    );
  }
}

class ReceivedMessage extends StatelessWidget {
  final String text;
  final String time;

  ReceivedMessage({required this.text, required this.time});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: Container(
            margin: EdgeInsets.symmetric(vertical: 5),
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.only(
                //topLeft: Radius.circular(15),
                topRight: Radius.circular(15),
                bottomRight: Radius.circular(15),
                bottomLeft: Radius.circular(15),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TitleText(
                  text: text,
                  color: Colors.black,
                  fontSize: 14,
                  fontFamily: FontUtil.OPENSANS,
                ),
                SizedBox(height: 5),
              ],
            ),
          ),
        ),
        TitleText(text: time, color: Colors.black, fontSize: 11),
      ],
    );
  }
}

class ChatInputField extends StatelessWidget {
  Function onSent;
  ChatInputField({
    Key? key,
    required this.onSent,
  }) : super(key: key);
  TextEditingController textEditingController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      margin: EdgeInsets.all(12),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(35),
          border: Border.all(width: 0.5, color: Colors.grey)),
      child: Row(
        children: [
          IconButton(
            icon: Icon(Icons.attach_file, color: Colors.grey),
            onPressed: () {},
          ),
          Expanded(
            child: TextField(
              controller: textEditingController,
              decoration: InputDecoration(
                hintStyle: TextStyle(color: AppColors.greyDark),
                hintText: "Type a message...",
                border: InputBorder.none,
              ),
            ),
          ),
          CircleAvatar(
            backgroundColor: AppColors.colorPrimary,
            child: Padding(
              padding: const EdgeInsets.all(2.0),
              child: IconButton(
                icon: Image.asset(
                  "assets/images/send_icon.png",
                  color: Colors.white,
                ),
                onPressed: () {
                  if (textEditingController.text.isNotEmpty) {
                    onSent(textEditingController.text);
                    textEditingController.text = "";
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
