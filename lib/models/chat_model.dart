import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:socialmediaapp/models/messages_model.dart';

class ChatModel {
  final String chatId;
  final String user1;
  final String user2;
  final List<MessageModel> messages;
  final Timestamp lastUpdated;

  ChatModel({
    required this.chatId,
    required this.user1,
    required this.user2,
    required this.messages,
    required this.lastUpdated,
  });

  // Convert Firestore document to ChatModel
  factory ChatModel.fromJson(Map<String, dynamic> json, String docId) {
    return ChatModel(
      chatId: docId,
      user1: json['user1'],
      user2: json['user2'],
      lastUpdated: json['lastUpdated'],
      messages: (json['messages'] as List<dynamic>)
          .map((message) => MessageModel.fromJson(message))
          .toList(),
    );
  }

  // Convert ChatModel to Firestore format
  Map<String, dynamic> toJson() {
    return {
      'user1': user1,
      'user2': user2,
      'lastUpdated': lastUpdated,
      'messages': messages.map((msg) => msg.toJson()).toList(),
    };
  }
}
