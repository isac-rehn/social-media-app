import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:socialmediaapp/services/firebase_services.dart';
import 'dart:convert';
// ignore: depend_on_referenced_packages
import 'package:http/http.dart' as http;

void getTokenAndStore() async {
  FirebaseMessaging messaging = FirebaseMessaging.instance;

  await messaging.requestPermission();

  String? token = await messaging.getToken();
  try {
    await FirebaseServices.USER_DATA_REF
        .doc(FirebaseAuth.instance.currentUser!.uid)
        .update({
      'fcmtoken': token,
    });
  } catch (e) {}
}

void sendNotification(String type, String userName, String targetUserId) async {
  var title = "";
  var body = "";
  var token = "";

  if (type == "like") {
    title = "New Like on your Post!";
    body = "$userName like your post";
  } else if (type == "comment") {
    title = "New Comment on your Post!";
    body = "$userName commented on your post";
  } else if (type == "msg") {
    title = "You have new Message!";
    body = "$userName sent a message.";
  } else {
    title = "App Notification";
    body = "";
  }

  var data = await FirebaseServices.USER_DATA_REF
      .where('userID', isEqualTo: targetUserId)
      .get();

  var result = data as QuerySnapshot<Map<String, dynamic>>;
  token = result.docs.first.data()['fcmtoken'];

  sendPushNotification(
    targetToken: token,
    title: title,
    body: body,
    data: {
      'type': 'like',
      'postId': '123abc',
    },
  );
}

Future<void> sendPushNotification({
  required String targetToken,
  required String title,
  required String body,
  Map<String, String>? data,
}) async {
  const String serverKey = 'YOUR_FCM_SERVER_KEY';

  try {
    final response = await http.post(
      Uri.parse('https://fcm.googleapis.com/fcm/send'),
      headers: <String, String>{
        'Content-Type': 'application/json',
        'Authorization': 'key=$serverKey',
      },
      body: jsonEncode({
        'to': targetToken,
        'notification': {
          'title': title,
          'body': body,
          'sound': 'default',
        },
        'data': data ?? {},
      }),
    );

    if (response.statusCode == 200) {
      print('✅ Notification sent');
    } else {
      print('❌ Failed to send notification: ${response.body}');
    }
  } catch (e) {
    print('❗Error sending notification: $e');
  }
}
