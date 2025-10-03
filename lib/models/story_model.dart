import 'package:cloud_firestore/cloud_firestore.dart';

class StoryModel {
  final String storyId;
  final String userId;
  final String userName;
  final String imageUrl;
  final String description;
  final Timestamp timestamp;

  StoryModel({
    required this.storyId,
    required this.userId,
    required this.userName,
    required this.imageUrl,
    required this.description,
    required this.timestamp,
  });

  factory StoryModel.fromJson(Map<String, dynamic> json) {
    return StoryModel(
      storyId: json['storyId'],
      userId: json['userId'],
      userName: json['userName'],
      imageUrl: json['imageUrl'],
      description: json['description'] ?? "",
      timestamp: json['timestamp'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'storyId': storyId,
      'userId': userId,
      'userName': userName,
      'imageUrl': imageUrl,
      'description': description,
      'timestamp': timestamp,
    };
  }
}
