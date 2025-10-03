import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:socialmediaapp/controllers/chat_controller.dart';
import 'package:socialmediaapp/screens/conversation_screen.dart';
import 'package:socialmediaapp/services/firebase_services.dart';
import 'package:socialmediaapp/utils/app_colors.dart';
import 'package:socialmediaapp/utils/app_constant.dart';
import 'package:socialmediaapp/utils/common_widget.dart';
import 'package:socialmediaapp/utils/title_text.dart';

class VerificationScreen extends StatelessWidget {
  final List<UserVerification> users = [
    UserVerification(
      name: "William",
      imageUrl: "https://i.pravatar.cc/150?img=1",
      time: "3:00 pm",
    ),
    UserVerification(
      name: "Jhone",
      imageUrl: "https://i.pravatar.cc/150?img=2",
      time: "3:00 pm",
    ),
  ];

  ChatController chatController = Get.put(ChatController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        title: Text(
          "Verification",
          style: TextStyle(
              fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: StreamBuilder<List<Map<String, dynamic>>>(
          stream: chatController.getRequests(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            }
            if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return Center(child: Text("No chat requests available"));
            }

            List<Map<String, dynamic>> requests = snapshot.data!;

            return ListView.builder(
              itemCount: requests.length,
              itemBuilder: (context, index) {
                var request = requests[index];
                String requestId = request['requestId'];
                String senderId = request['senderId'];
                String userName = request['userName'];
                String message = request['message'];

                return VerificationCard(
                    userName: userName,
                    message: message,
                    time: "Now",
                    onAccept: () async {
                      var chatID = await chatController.acceptRequest(
                          requestId, senderId, userName);

                      Navigator.push(context, MaterialPageRoute(builder: (c) {
                        return ChatScreen(
                          chatId: chatID,
                        );
                      }));
                    },
                    onReject: () {
                      chatController.rejectRequest(requestId);
                    });
              },
            );
          },
        ),
      ),
    );
  }
}

class VerificationCard extends StatelessWidget {
  final String userName;
  final String message;
  final String time;
  final Function onAccept;
  final Function onReject;

  const VerificationCard(
      {super.key,
      required this.userName,
      required this.message,
      required this.time,
      required this.onAccept,
      required this.onReject});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(
                    AppConstant.person1ImageURL,
                    width: 80,
                    height: 80,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    userName,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text(
                    message,
                    style: TextStyle(fontSize: 13, color: Colors.grey),
                  ),
                  SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // ElevatedButton(
                      //   style: ElevatedButton.styleFrom(
                      //     backgroundColor: Colors.green,
                      //     shape: RoundedRectangleBorder(
                      //         borderRadius: BorderRadius.circular(8)),
                      //   ),
                      //   onPressed: () {},
                      //   child: Text("Details",
                      //       style: TextStyle(color: Colors.white)),
                      // ),
                      // SizedBox(width: 8),
                      // ElevatedButton(
                      //   style: ElevatedButton.styleFrom(
                      //     backgroundColor: Colors.orange,
                      //     shape: RoundedRectangleBorder(
                      //         borderRadius: BorderRadius.circular(8)),
                      //   ),
                      //   onPressed: () {},
                      //   child: Text("Accept",
                      //       style: TextStyle(color: Colors.white)),
                      // ),
                      Container(
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  onReject();
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                      vertical: 2, horizontal: 15),
                                  decoration: BoxDecoration(
                                      color: AppColors.colorPrimary,
                                      borderRadius: BorderRadius.circular(5)),
                                  child: TitleText(
                                    text: "Cancel",
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                              SizedBox(width: 8),
                              GestureDetector(
                                onTap: () {
                                  Fluttertoast.showToast(
                                    msg: "You Accept $userName Request",
                                    backgroundColor: Colors.white,
                                    textColor: AppColors.colorPrimary,
                                  );
                                  onAccept();
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                      vertical: 2, horizontal: 15),
                                  decoration: BoxDecoration(
                                      color: AppColors.darkOrange,
                                      borderRadius: BorderRadius.circular(5)),
                                  child: TitleText(
                                    text: "Accept",
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(width: 4), SizedBox(width: 4),
                      Container(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Icon(Icons.access_time,
                                color: Colors.grey, size: 18),
                            SizedBox(width: 4),
                            Text(
                              time,
                              style:
                                  TextStyle(color: Colors.grey, fontSize: 12),
                            ),
                          ],
                        ),
                      )
                    ],
                  )
                ],
              ),
            ),
            GestureDetector(
              onTap: () {
                onReject();
              },
              child: Icon(Icons.close, color: Colors.red),
            )
          ],
        ),
      ),
    );
  }
}

class UserVerification {
  final String name;
  final String imageUrl;
  final String time;

  UserVerification(
      {required this.name, required this.imageUrl, required this.time});
}
