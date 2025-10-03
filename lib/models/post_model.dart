import 'package:cloud_firestore/cloud_firestore.dart';

class PostModel {
  String userName;
  String postId;
  String userId;
  String description;
  String transitType;
  String postType;
  String route;
  String imageUrl;
  Timestamp timestamp;
  int likesCount;
  int commentsCount;
  int repostCount;

//UI
  bool isLiked = false;
  bool isbookMarked = false;

  PostModel({
    required this.userName,
    required this.postId,
    required this.userId,
    required this.description,
    required this.transitType,
    required this.postType,
    required this.route,
    required this.imageUrl,
    required this.timestamp,
    required this.likesCount,
    required this.commentsCount,
    required this.repostCount,
  });

  // Convert to JSON (for Firestore)
  Map<String, dynamic> toJson() {
    return {
      'userName': userName,
      'postId': postId,
      'userId': userId,
      'description': description,
      'transitType': transitType,
      'postType': postType,
      'route': route,
      'imageUrl': imageUrl,
      'timestamp': timestamp,
      'likesCount': likesCount,
      'commentsCount': commentsCount,
      'repostCount': repostCount,
    };
  }

  // Convert from Firestore
  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(
      userName: json['userName'] ?? "",
      postId: json['postId'],
      userId: json['userId'],
      description: json['description'],
      transitType: json['transitType'],
      postType: json['postType'] ?? "",
      route: json['route'],
      imageUrl: json['imageUrl'],
      timestamp: json['timestamp'],
      likesCount: json['likesCount'] ?? 0,
      commentsCount: json['commentsCount'] ?? 0,
      repostCount: json['repostCount'] ?? 0,
    );
  }
}
