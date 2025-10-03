import 'package:cloud_firestore/cloud_firestore.dart';

class LikeModel {
  String postId;
  String userId;
  Timestamp timestamp;

  LikeModel({
    required this.postId,
    required this.userId,
    required this.timestamp,
  });

  Map<String, dynamic> toJson() {
    return {
      'postId': postId,
      'userId': userId,
      'timestamp': timestamp,
    };
  }

  factory LikeModel.fromJson(Map<String, dynamic> json) {
    return LikeModel(
      postId: json['postId'],
      userId: json['userId'],
      timestamp: json['timestamp'],
    );
  }
}
