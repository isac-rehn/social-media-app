import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:socialmediaapp/firebase_options.dart';
import 'package:socialmediaapp/screens/about_us_screen.dart';
import 'package:socialmediaapp/screens/auth_option_screen.dart';
import 'package:socialmediaapp/screens/comments_screen.dart';
import 'package:socialmediaapp/screens/conversation_screen.dart';
import 'package:socialmediaapp/screens/faq_screen.dart';
import 'package:socialmediaapp/screens/inbox_screen.dart';
import 'package:socialmediaapp/screens/main_screen.dart';
import 'package:socialmediaapp/screens/notification_screen.dart';
import 'package:socialmediaapp/screens/profile_dashboard.dart';
import 'package:socialmediaapp/screens/saved_post.dart';
import 'package:socialmediaapp/screens/search_result.dart';
import 'package:socialmediaapp/screens/sign_in_screen.dart';
import 'package:socialmediaapp/screens/splash.dart';
import 'package:socialmediaapp/screens/terms_screen.dart';
import 'package:socialmediaapp/screens/verification.dart';

Future<void> main() async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  const AndroidInitializationSettings androidSettings =
      AndroidInitializationSettings('@mipmap/ic_launcher');

  const InitializationSettings initSettings = InitializationSettings(
    android: androidSettings,
  );

  await flutterLocalNotificationsPlugin.initialize(initSettings);

  FirebaseMessaging.onMessage.listen((RemoteMessage message) {
    showLocalNotification(message);
  });
  runApp(MaterialApp(home: SplashScreen()));
}

// Required for background messages
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  print('🔔 Background message: ${message.messageId}');
}

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

void showLocalNotification(RemoteMessage message) {
  RemoteNotification? notification = message.notification;
  AndroidNotification? android = message.notification?.android;

  if (notification != null && android != null) {
    flutterLocalNotificationsPlugin.show(
      notification.hashCode,
      notification.title,
      notification.body,
      NotificationDetails(
        android: AndroidNotificationDetails(
          'push_alerts',
          'App Notification',
          channelDescription: 'This channel is used for app notifications',
          importance: Importance.max,
          priority: Priority.high,
          icon: '@mipmap/ic_launcher',
        ),
      ),
    );
  }
}
