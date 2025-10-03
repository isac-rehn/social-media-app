import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:socialmediaapp/models/post_model.dart';
import 'package:socialmediaapp/screens/drawer.dart';
import 'package:socialmediaapp/screens/main_screen.dart';
import 'package:socialmediaapp/services/firebase_services.dart';
import 'package:socialmediaapp/utils/app_colors.dart';
import 'package:socialmediaapp/utils/fonts_utils.dart';
import 'package:socialmediaapp/utils/title_text.dart';

import '../controllers/post_controller.dart';

class SavedPost extends StatefulWidget {
  const SavedPost({super.key});

  @override
  State<SavedPost> createState() => _SavedPostState();
}

class _SavedPostState extends State<SavedPost> {
  PostController postController = Get.put(PostController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.backGroundColor,
        title: TitleText(
            text: 'Saved Post',
            fontSize: 22,
            fontFamily: FontUtil.ROBOTO,
            fontWeight: FontWeight.w500),
        centerTitle: true,
        actions: [
          IconButton(icon: Icon(Icons.search), onPressed: () {}),
        ],

        // leading:
        //     IconButton(icon: Icon(Icons.notifications_none), onPressed: () {}),
      ),
      body: Container(
        margin: EdgeInsets.all(12),
        child: StreamBuilder<List<String>>(
          stream: postController.getBookmarkedPosts(),
          builder: (context, snapshot) {
            if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return Center(child: Text('No saved posts'));
            }

            List<String> bookmarkedPostIds = snapshot.data!;

            return FutureBuilder<QuerySnapshot>(
              future: FirebaseServices.POST_DATA_REF
                  .where(FieldPath.documentId, whereIn: bookmarkedPostIds)
                  .get(),
              builder: (context, postSnapshot) {
                if (!postSnapshot.hasData)
                  return Center(child: CircularProgressIndicator());

                List<PostModel> savedPosts = postSnapshot.data!.docs
                    .map((doc) =>
                        PostModel.fromJson(doc.data() as Map<String, dynamic>))
                    .toList();

                return ListView.builder(
                  itemCount: savedPosts.length,
                  itemBuilder: (context, index) {
                    PostModel post = savedPosts[index];
                    return HomeScreen.buildPost(context, post, () {}, () {});
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }
}
