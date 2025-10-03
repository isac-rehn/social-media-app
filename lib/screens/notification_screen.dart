import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:socialmediaapp/utils/app_colors.dart';
import 'package:socialmediaapp/utils/app_constant.dart';
import 'package:socialmediaapp/utils/fonts_utils.dart';
import 'package:socialmediaapp/utils/title_text.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ChatScreen(),
    );
  }
}

class ChatScreen extends StatelessWidget {
  final List<NotificationModel> chatList = [
    // NotificationModel(
    //     name: "Bull",
    //     message: "Hania Send you a Message.",
    //     time: "3 days ago",
    //     image: "assets/bull.png",
    //     isOnline: true),
    // NotificationModel(
    //     name: "Dora",
    //     message: "Alina responded to your post.",
    //     time: "3 days ago",
    //     image: "assets/dora.png",
    //     isOnline: true),
    // NotificationModel(
    //     name: "Kathern",
    //     message: "Alina responded to your post.",
    //     time: "1 week ago",
    //     image: "assets/kathern.png",
    //     isOnline: false),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // leading: IconButton(
        //   icon: const Icon(Icons.arrow_back, color: Colors.black),
        //   onPressed: () {
        //     // Navigator.pop(context);
        //   },
        // ),
        backgroundColor: AppColors.backGroundColor,
        centerTitle: true,
        title: TitleText(
            text: "Notification",
            fontSize: 22,
            fontFamily: FontUtil.ROBOTO,
            fontWeight: FontWeight.w500),
        elevation: 0,
      ),
      backgroundColor: Colors.white,
      body: chatList.isEmpty
          ? Center(
              child: Text('No Notification'),
            )
          : ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              itemCount: chatList.length,
              itemBuilder: (context, index) {
                return ChatTile(chat: chatList[index]);
              },
            ),
    );
  }
}

class ChatTile extends StatelessWidget {
  final NotificationModel chat;
  const ChatTile({super.key, required this.chat});

  @override
  Widget build(BuildContext context) {
    return Card(
      surfaceTintColor: AppColors.greyLight,
      color: AppColors.greyLight,
      margin: const EdgeInsets.symmetric(vertical: 5),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListTile(
          tileColor: AppColors.greyLight,
          leading: Stack(
            children: [
              Container(
                width: 50,
                height: 50,
                // color: Colors.amber,
                // margin: EdgeInsets.only(right: 10),
                child: Stack(
                  children: [
                    // Center(
                    //     child: Image.asset("assets/images/user_online_ring.png")),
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
            ],
          ),
          title: TitleText(
              text: chat.message,
              fontSize: 16,
              fontFamily: FontUtil.ROBOTO,
              fontWeight: FontWeight.w600),
          subtitle: TitleText(
              text: chat.time,
              // overflow: TextOverflow.ellipsis,
              maxLines: 1,
              fontSize: 14,
              color: Colors.grey),
        ),
      ),
    );
  }
}

class NotificationModel {
  final String name;
  final String message;
  final String time;
  final String image;
  final bool isOnline;

  NotificationModel(
      {required this.name,
      required this.message,
      required this.time,
      required this.image,
      required this.isOnline});
}
