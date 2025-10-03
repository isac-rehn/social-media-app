import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:socialmediaapp/controllers/auth_controllers.dart';
import 'package:socialmediaapp/models/post_model.dart';
import 'package:socialmediaapp/models/story_model.dart';
import 'package:socialmediaapp/services/firebase_services.dart';

import '../models/  comment_model.dart';

class PostController extends GetxController {
  FirebaseAuth firebaseInstance = FirebaseAuth.instance;
  FirebaseFirestore fireStore = FirebaseFirestore.instance;

  RxBool isLoading = false.obs;

  List<PostModel> postList = [];
  List<PostModel> searchList = [];
  List<PostModel> categoriesPost = [];

  Future<bool> createPost({
    required String description,
    required String transitType,
    required String postType,
    required String route,
    required File? imageFile,
  }) async {
    isLoading.value = true;
    try {
      var userId = firebaseInstance.currentUser!.uid;
      var imageUrl =
          imageFile != null ? await _uploadImage(imageFile, "posts") : "";
      final postRef = FirebaseServices.POST_DATA_REF.doc();
      var post = PostModel(
          userName: AuthControllers.currentUserName,
          postId: postRef.id,
          userId: userId,
          description: description,
          transitType: transitType,
          postType: postType,
          route: route,
          imageUrl: imageUrl,
          timestamp: Timestamp.now(),
          likesCount: 0,
          commentsCount: 0,
          repostCount: 0);

      await postRef.set(post.toJson());
      Fluttertoast.showToast(msg: "Post Uploaded");
    } catch (e) {
      Fluttertoast.showToast(msg: "Failed to upload post");
      isLoading.value = false;
      return false;
    }
    isLoading.value = false;
    return true;
  }

  Future<bool> sharePost(PostModel post) async {
    isLoading.value = true;
    try {
      var userId = firebaseInstance.currentUser!.uid;

      final postRef = FirebaseServices.POST_DATA_REF.doc();
      // var post = PostModel(
      //     userName: AuthControllers.currentUserName,
      //     postId: postRef.id,
      //     userId: userId,
      //     description: description,
      //     transitType: transitType,
      //     postType: postType,
      //     route: route,
      //     imageUrl: imageUrl,
      //     timestamp: Timestamp.now(),
      //     likesCount: 0,
      //     commentsCount: 0,
      //     repostCount: 0);

      post.userId = userId;
      post.userName = AuthControllers.currentUserName;
      post.postId = postRef.id;

      await postRef.set(post.toJson());
      Fluttertoast.showToast(msg: "Post Shared");
    } catch (e) {
      Fluttertoast.showToast(msg: "Failed to upload post");
      isLoading.value = false;
      return false;
    }
    isLoading.value = false;
    return true;
  }

  // Function to upload image to Firebase Storage
  Future<String> _uploadImage(File? _imageFile, String folder) async {
    if (_imageFile == null) return "";

    try {
      // Create a reference to Firebase Storage
      String fileName = DateTime.now().millisecondsSinceEpoch.toString();
      Reference storageRef =
          FirebaseStorage.instance.ref().child('$folder/$fileName.jpg');

      // Upload the file
      UploadTask uploadTask = storageRef.putFile(_imageFile!);

      // Wait for upload to complete
      TaskSnapshot snapshot = await uploadTask;

      // Get the download URL
      String downloadUrl = await snapshot.ref.getDownloadURL();
      return downloadUrl;
    } catch (e) {
      print("Error uploading image: $e");
    }
    return "";
  }

  Future<void> getPosts() async {
    try {
      isLoading.value = true;
      var result = await FirebaseServices.POST_DATA_REF
          // .orderBy('timestamp', descending: true)
          .get();

      List<PostModel> posts = result.docs.map((doc) {
        return PostModel.fromJson(doc.data() as Map<String, dynamic>);
      }).toList();
      posts
          .sort((a, b) => b.timestamp.toDate().compareTo(a.timestamp.toDate()));

      searchList = postList = posts;
    } catch (e) {
      print(e);
    }
    isLoading.value = false;
  }

  Future<void> onSearch(String v) async {
    try {
      isLoading.value = true;

      searchList = postList.where((post) {
        final userNameLower = post.userName.toLowerCase();
        final descriptionLower = post.description.toLowerCase();
        final searchLower = v.toLowerCase();

        return userNameLower.contains(searchLower) ||
            descriptionLower.contains(searchLower);
      }).toList();

      if (v.isEmpty || v.length < 3) {
        searchList = postList;
      }
    } catch (e) {
      print(e);
    }
    isLoading.value = false;
  }

  Future<void> addComment(String postId, String text) async {
    if (text.isEmpty) return;
    final commentRef = FirebaseFirestore.instance
        .collection('posts')
        .doc(postId)
        .collection('comments')
        .doc();

    final postRef = FirebaseFirestore.instance.collection('posts').doc(postId);
    var userId = firebaseInstance.currentUser!.uid;

    await FirebaseFirestore.instance.runTransaction((transaction) async {
      CommentModel commentModel = CommentModel(
          commentId: commentRef.id,
          postId: postId,
          userId: userId,
          userName: AuthControllers.currentUserName,
          text: text,
          timestamp: Timestamp.now());

      transaction.set(commentRef, commentModel.toJson());

      transaction.update(postRef, {'commentsCount': FieldValue.increment(1)});
    });
  }

  Stream<List<CommentModel>> getComments(String postId) {
    return FirebaseServices.POST_DATA_REF
        .doc(postId)
        .collection('comments')
        //.orderBy('timestamp', descending: true) // Latest comments first
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) =>
                CommentModel.fromJson(doc.data() as Map<String, dynamic>))
            .toList());
  }

  Future<void> likePost(String postId, int index) async {
    String userId = firebaseInstance.currentUser!.uid;
    final likeRef =
        FirebaseFirestore.instance.collection('likes').doc('$postId-$userId');

    final postRef = FirebaseServices.POST_DATA_REF.doc(postId);

    await FirebaseFirestore.instance.runTransaction((transaction) async {
      final docSnapshot = await transaction.get(postRef);
      if (!docSnapshot.exists) return;

      if ((await likeRef.get()).exists) {
        transaction.delete(likeRef);
        transaction.update(postRef, {'likesCount': FieldValue.increment(-1)});
      } else {
        transaction.set(likeRef, {'postId': postId, 'userId': userId});
        transaction.update(postRef, {'likesCount': FieldValue.increment(1)});
      }
    });
    isLoading.value = true;
    if (postList[index].isLiked) {
      postList[index].likesCount -= 1;
    } else {
      postList[index].likesCount += 1;
    }
    postList[index].isLiked = !postList[index].isLiked;

    isLoading.value = false;

    // getPosts();
  }

  Future<void> likePost2(PostModel post) async {
    String userId = firebaseInstance.currentUser!.uid;
    final likeRef = FirebaseFirestore.instance
        .collection('likes')
        .doc('${post.postId}-$userId');

    final postRef = FirebaseServices.POST_DATA_REF.doc(post.postId);

    await FirebaseFirestore.instance.runTransaction((transaction) async {
      final docSnapshot = await transaction.get(postRef);
      if (!docSnapshot.exists) return;

      if ((await likeRef.get()).exists) {
        transaction.delete(likeRef);
        transaction.update(postRef, {'likesCount': FieldValue.increment(-1)});
      } else {
        transaction.set(likeRef, {'postId': post.postId, 'userId': userId});
        transaction.update(postRef, {'likesCount': FieldValue.increment(1)});
      }
    });
    isLoading.value = true;
    if (post.isLiked) {
      post.likesCount -= 1;
    } else {
      post.likesCount += 1;
    }
    post.isLiked = !post.isLiked;

    isLoading.value = false;

    // getPosts();
  }

  Future<void> uploadStory(File imageFile) async {
    try {
      String userId = firebaseInstance.currentUser!.uid;
      var storiesRef = FirebaseServices.STORIES_DATA_REF.doc(userId);
      String storyId = storiesRef.id;
      String filePath = 'stories/$userId/$storyId.jpg';

      // Upload image to Firebase Storage
      UploadTask uploadTask =
          FirebaseStorage.instance.ref().child(filePath).putFile(imageFile);

      TaskSnapshot taskSnapshot = await uploadTask;
      String imageUrl = await taskSnapshot.ref.getDownloadURL();

      await storiesRef.set(StoryModel(
              storyId: storyId,
              userId: userId,
              userName: AuthControllers.currentUserName,
              imageUrl: imageUrl,
              description: "",
              timestamp: Timestamp.now())
          .toJson());

      print('Story uploaded successfully!');
    } catch (e) {
      print('Error uploading story: $e');
    }
  }

  Future<void> uploadStoryFromPost(String imageFile, String desc) async {
    try {
      String userId = firebaseInstance.currentUser!.uid;
      var storiesRef = FirebaseServices.STORIES_DATA_REF.doc(userId);
      String storyId = storiesRef.id;

      // Upload image to Firebase Storage

      await storiesRef.set(StoryModel(
              storyId: storyId,
              userId: userId,
              userName: AuthControllers.currentUserName,
              imageUrl: imageFile,
              description: desc,
              timestamp: Timestamp.now())
          .toJson());

      print('Story uploaded successfully!');
    } catch (e) {
      print('Error uploading story: $e');
    }
  }

  Stream<List<StoryModel>> getStories() {
    String currentUserId = firebaseInstance.currentUser!.uid;

    return FirebaseFirestore.instance
        .collection('stories')
        .orderBy('timestamp', descending: true) // Latest stories first
        .snapshots()
        .map((snapshot) {
      List<StoryModel> stories = snapshot.docs
          .map((doc) => StoryModel.fromJson(doc.data() as Map<String, dynamic>))
          .toList();

      // var time = Timestamp.now().seconds - stories[1].timestamp.seconds;
      // print(time);

      // stories = stories.where((v)
      //   => ((Timestamp.now().seconds - v.timestamp.seconds)>86400)
      // )).toList();

      stories = stories
          .where((item) =>
              (Timestamp.now().seconds - item.timestamp.seconds) < 86400)
          .toList();

      stories.sort((a, b) {
        if (a.userId == currentUserId) return -1;
        if (b.userId == currentUserId) return 1;
        return 0;
      });

      return stories;
    });
  }

  Future<void> toggleBookmark(String postId, bool value) async {
    String userId = firebaseInstance.currentUser!.uid;

    final docRef =
        FirebaseFirestore.instance.collection('bookmarks').doc(userId);

    final doc = await docRef.get();
    // if (doc.exists) {
    //   Map<String, dynamic> bookmarks = doc.data()!;
    //   if (bookmarks.containsKey(postId)) {
    //     // If already bookmarked, remove it
    //     await docRef.update({postId: FieldValue.delete()});
    //   } else {
    //     // Otherwise, add it
    //     await docRef.update({postId: true});
    //   }
    // } else {
    //   // Create new doc if user has no bookmarks
    //   await docRef.set({postId: true});
    // }
    try {
      await docRef.update({postId: value ? value : FieldValue.delete()});
    } catch (e) {}
  }

  Stream<List<String>> getBookmarkedPosts() {
    String userId = firebaseInstance.currentUser!.uid;

    return FirebaseFirestore.instance
        .collection('bookmarks')
        .doc(userId)
        .snapshots()
        .map((snapshot) {
      if (snapshot.exists) {
        return (snapshot.data()?.keys.toList() ?? []) as List<String>;
      }
      return [];
    });
  }

  void filterPost(v) {
    try {
      isLoading.value = true;

      categoriesPost = postList.where((post) {
        final type = post.postType;

        return v == type;
      }).toList();
    } catch (e) {
      print(e);
    }
    isLoading.value = false;
  }
}
