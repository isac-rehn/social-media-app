import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:fluttertoast/fluttertoast.dart';

import 'package:get/get.dart';
import 'package:socialmediaapp/controllers/auth_controllers.dart';
import 'package:socialmediaapp/models/chat_model.dart';
import 'package:socialmediaapp/models/messages_model.dart';
import 'package:socialmediaapp/services/firebase_services.dart';

import 'package:rxdart/rxdart.dart' as rxdart;
import 'package:socialmediaapp/services/notification_services.dart';

class ChatController extends GetxController {
  FirebaseAuth firebaseInstance = FirebaseAuth.instance;
  FirebaseFirestore fireStore = FirebaseFirestore.instance;

  RxBool isLoading = false.obs;

  RxString otherUserName = "".obs;
  RxString otherUserID = "".obs;

  Future<void> sendRequest(String postId, String receiverId) async {
    isLoading.value = true;
    final requestRef = FirebaseServices.REQUESTS_DATA_REF.doc();
    var senderId = firebaseInstance.currentUser!.uid;
    bool chatExists = await checkIfChatExists(senderId, receiverId);

    if (chatExists) {
      Fluttertoast.showToast(msg: "Chat already exists. Request not sent.");
      return;
    }
    await requestRef.set({
      'requestId': requestRef.id,
      'postId': postId,
      'senderId': senderId,
      'receiverId': receiverId,
      'status': 'pending',
      'message': 'Sent you connecting request',
      'userName': AuthControllers.currentUserName,
      'timestamp': FieldValue.serverTimestamp(),
    });
    Fluttertoast.showToast(msg: "Request sent.");
    isLoading.value = false;
  }

  Stream<List<Map<String, dynamic>>> getRequests() {
    var userId = firebaseInstance.currentUser!.uid;

    return FirebaseFirestore.instance
        .collection('requests')
        .where('receiverId', isEqualTo: userId)
        .where('status', isEqualTo: 'pending')
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => doc.data()).toList());
  }

  Future<bool> checkIfChatExists(String user1, String user2) async {
    final chatRef = FirebaseFirestore.instance.collection('chats');

    // Query where either user1 is the sender and user2 is the receiver OR vice versa
    final querySnapshot = await chatRef
        .where('user1', isEqualTo: user1)
        .where('user2', isEqualTo: user2)
        .get();

    final reverseQuerySnapshot = await chatRef
        .where('user1', isEqualTo: user2)
        .where('user2', isEqualTo: user1)
        .get();

    return querySnapshot.docs.isNotEmpty ||
        reverseQuerySnapshot.docs.isNotEmpty;
  }

  Future<String> acceptRequest(
      String requestId, String user1, String user1Name) async {
    await FirebaseServices.REQUESTS_DATA_REF.doc(requestId).update({
      'status': 'accepted',
    });

    final chatRef = FirebaseFirestore.instance.collection('chats').doc();
    var user2 = firebaseInstance.currentUser!.uid;

    await chatRef.set({
      'user1': user1,
      'user1Name': user1Name,
      'user2': user2,
      'user2Name': AuthControllers.currentUserName,
      'messages': [],
    });
    return chatRef.id;
  }

  Future<void> rejectRequest(String requestId) async {
    await FirebaseServices.REQUESTS_DATA_REF.doc(requestId).update({
      'status': 'rejected',
    });
  }

  Future<void> sendMessage(String chatId, MessageModel message) async {
    final chatRef = FirebaseServices.CHATS_DATA_REF.doc(chatId);

    await chatRef.update({
      'messages': FieldValue.arrayUnion([message.toJson()]),
      'lastUpdated': FieldValue.serverTimestamp(),
    });

    sendNotification("msg", otherUserName.value, otherUserID.value);
  }

  Stream<List<MessageModel>> getMessages(String chatId) {
    return FirebaseFirestore.instance
        .collection('chats')
        .doc(chatId)
        .snapshots()
        .map((snapshot) {
      if (!snapshot.exists) return [];
      List<dynamic> messagesJson = snapshot.data()?['messages'] ?? [];
      return messagesJson.map((msg) => MessageModel.fromJson(msg)).toList();
    });
  }

  Stream<List<ChatModel>> getUserChats() {
    var userId = firebaseInstance.currentUser!.uid;

    return FirebaseFirestore.instance
        .collection('chats')
        .where('user1', isEqualTo: userId)
        .where('user2', isEqualTo: userId)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => ChatModel.fromJson(doc.data(), doc.id))
          .toList();
    });
  }

  getUserName(String chatId) async {
    var result = await FirebaseServices.CHATS_DATA_REF.doc(chatId).get();
    var chat = result.data() as Map<String, dynamic>;
    print(chat);

    String user1 = chat['user1'];
    String user2 = chat['user2'];
    String user2Name = chat['user2Name'];
    String user1Name = chat['user1Name'];

    String name =
        user1 == FirebaseAuth.instance.currentUser!.uid ? user2Name : user1Name;

    otherUserID.value =
        FirebaseAuth.instance.currentUser!.uid == user1 ? user1 : user2;

    otherUserName.value = name;
    ;
  }

  Stream<List<QueryDocumentSnapshot>> getChatsStream() {
    var userId = FirebaseAuth.instance.currentUser!.uid;

    var query1 = FirebaseServices.CHATS_DATA_REF
        .where('user1', isEqualTo: userId)
        .snapshots()
        .map((snapshot) => snapshot.docs);

    var query2 = FirebaseServices.CHATS_DATA_REF
        .where('user2', isEqualTo: userId)
        .snapshots()
        .map((snapshot) => snapshot.docs);
    return rxdart.Rx.combineLatest2(query1, query2,
        (List<QueryDocumentSnapshot> a, List<QueryDocumentSnapshot> b) {
      return [...a, ...b]; // Merge results
    });
  }
}
