import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:socialmediaapp/screens/drawer.dart';
import 'package:socialmediaapp/screens/main_screen.dart';
import 'package:socialmediaapp/utils/app_colors.dart';
import 'package:socialmediaapp/utils/fonts_utils.dart';
import 'package:socialmediaapp/utils/title_text.dart';

import '../controllers/post_controller.dart';

class StorySelectionPost extends StatefulWidget {
  const StorySelectionPost({super.key});

  @override
  State<StorySelectionPost> createState() => _StorySelectionPostState();
}

class _StorySelectionPostState extends State<StorySelectionPost> {
  PostController postController = Get.put(PostController());
  bool isSearchField = true;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      postController.getPosts();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.backGroundColor,
        appBar: AppBar(
            backgroundColor: AppColors.backGroundColor,
            title: Text("Select Post")

            // leading:
            //     IconButton(icon: Icon(Icons.notifications_none), onPressed: () {}),
            ),
        body: Obx(() {
          return Container(
            margin: EdgeInsets.all(12),
            child: Column(
              children: [
                // HomeScreen.buildCategoryTabs(),
                SizedBox(
                  height: 20,
                ),
                Expanded(
                  child: postController.isLoading.value
                      ? Expanded(
                          child: Center(
                            child: CircularProgressIndicator(),
                          ),
                        )
                      : postController.postList.isEmpty
                          ? Expanded(
                              child: Center(
                              child: Text("Result not found"),
                            ))
                          : Expanded(
                              child: ListView.builder(
                              itemCount: postController.postList.length,
                              itemBuilder: (context, index) {
                                return HomeScreen.buildPost(
                                    context,
                                    postController.postList[index],
                                    () {
                                      // postController.likePost(
                                      //     postController.postList[index].postId,
                                      //     index);
                                    },
                                    () {},
                                    isSelection: false,
                                    onSelection: () async {
                                      await postController.uploadStoryFromPost(
                                          postController
                                              .postList[index].imageUrl,
                                          postController
                                              .postList[index].description);
                                      Navigator.pop(context);
                                    });
                              },
                            )),
                ),
              ],
            ),
          );
        }));
  }
}
