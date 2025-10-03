import 'package:async/async.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:socialmediaapp/controllers/chat_controller.dart';
import 'package:socialmediaapp/screens/conversation_screen.dart';
import 'package:socialmediaapp/screens/main_screen.dart';
import 'package:socialmediaapp/services/firebase_services.dart';
import 'package:socialmediaapp/utils/app_colors.dart';
import 'package:socialmediaapp/utils/app_constant.dart';
import 'package:socialmediaapp/utils/fonts_utils.dart';
import 'package:socialmediaapp/utils/title_text.dart';

class InboxScreen extends StatelessWidget {
  InboxScreen({super.key});

  ChatController chatController = Get.put(ChatController());

  final List<ChatModel2> chatList = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => MainScreen()),
              (Route<dynamic> route) => false,
            );
          },
        ),
        backgroundColor: AppColors.backGroundColor,
        centerTitle: true,
        title: TitleText(
            text: "Chat",
            fontSize: 22,
            fontFamily: FontUtil.ROBOTO,
            fontWeight: FontWeight.w500),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.black),
            onPressed: () {},
          ),
        ],
        elevation: 0,
      ),
      backgroundColor: Colors.white,
      body: StreamBuilder<List<QueryDocumentSnapshot>>(
        // stream: FirebaseServices.CHATS_DATA_REF
        //     .where('user1', isEqualTo: FirebaseAuth.instance.currentUser!.uid)
        //     .where('user2', isEqualTo: FirebaseAuth.instance.currentUser!.uid)
        //     .snapshots(),
        stream: chatController.getChatsStream(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text("No chats available"));
          }

          var chats = snapshot.data!;

          return ListView.builder(
            itemCount: chats.length,
            itemBuilder: (context, index) {
              var chat = chats[index];
              String chatId = chat.id;
              String user1 = chat['user1'];
              String user2 = chat['user2'];
              String user2Name = chat['user2Name'];
              String user1Name = chat['user1Name'];

              String otherUser = user1 == FirebaseAuth.instance.currentUser!.uid
                  ? user2Name
                  : user1Name;

              return ChatTile(
                  chat: ChatModel2(
                      name: otherUser,
                      message: "Sent a message",
                      time: "Just now",
                      image: "image",
                      isOnline: false,
                      chatId: chatId));
            },
          );
        },
      ),

      // ListView.builder(
      //   padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      //   itemCount: chatList.length,
      //   itemBuilder: (context, index) {
      //     return ChatTile(chat: chatList[index]);
      //   },
      // ),
    );
  }
}

class ChatTile extends StatelessWidget {
  final ChatModel2 chat;
  const ChatTile({super.key, required this.chat});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 5),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (c) {
            return ChatScreen(
              chatId: chat.chatId,
            );
          }));
        },
        tileColor: Colors.white,
        leading: Stack(
          children: [
            Container(
              width: 50,
              height: 50,
              // color: Colors.amber,
              // margin: EdgeInsets.only(right: 10),
              child: Stack(
                children: [
                  Center(
                      child: Image.asset("assets/images/user_online_ring.png")),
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
            if (chat.isOnline)
              Positioned(
                bottom: 2,
                right: 2,
                child: Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: Colors.green,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                ),
              ),
          ],
        ),
        title: TitleText(
            text: chat.name,
            fontSize: 16,
            fontFamily: FontUtil.ROBOTO,
            fontWeight: FontWeight.w600),
        subtitle: TitleText(
            text: chat.message,
            // overflow: TextOverflow.ellipsis,
            maxLines: 1,
            fontSize: 14,
            color: Colors.grey),
        trailing: TitleText(
            text: chat.time,
            fontFamily: FontUtil.OPENSANS,
            fontSize: 12,
            color: Colors.grey),
      ),
    );
  }
}

class ChatModel2 {
  final String name;
  final String message;
  final String time;
  final String image;
  final bool isOnline;
  final String chatId;

  ChatModel2(
      {required this.name,
      required this.message,
      required this.time,
      required this.image,
      required this.isOnline,
      required this.chatId});
}
