import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:socialmediaapp/screens/drawer.dart';
import 'package:socialmediaapp/screens/main_screen.dart';
import 'package:socialmediaapp/utils/app_colors.dart';
import 'package:socialmediaapp/utils/fonts_utils.dart';
import 'package:socialmediaapp/utils/title_text.dart';

import '../controllers/post_controller.dart';

class SearchResult extends StatefulWidget {
  const SearchResult({super.key});

  @override
  State<SearchResult> createState() => _SearchResultState();
}

class _SearchResultState extends State<SearchResult> {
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
          title: isSearchField
              ? TextField(
                  onChanged: (v) {
                    postController.onSearch(v);
                  },
                  decoration: InputDecoration(hintText: "Search ...."),
                )
              : TitleText(
                  text: 'Search Result',
                  fontSize: 22,
                  fontFamily: FontUtil.ROBOTO,
                  fontWeight: FontWeight.w500),
          centerTitle: true,
          actions: [
            isSearchField
                ? IconButton(
                    icon: Text(
                      "x",
                      style: TextStyle(fontSize: 24, color: Colors.black),
                    ),
                    onPressed: () {
                      setState(() {
                        isSearchField = false;
                      });
                    })
                : IconButton(
                    icon: Icon(Icons.search),
                    onPressed: () {
                      setState(() {
                        isSearchField = true;
                      });
                    }),
          ],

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
                      : postController.searchList.isEmpty
                          ? Expanded(
                              child: Center(
                              child: Text("Result not found"),
                            ))
                          : Expanded(
                              child: ListView.builder(
                              itemCount: postController.searchList.length,
                              itemBuilder: (context, index) {
                                return HomeScreen.buildPost(
                                    context, postController.searchList[index],
                                    () {
                                  postController.likePost(
                                      postController.searchList[index].postId,
                                      index);
                                }, () {
                                  postController.sharePost(
                                      postController.searchList[index]);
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
