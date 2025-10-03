import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:socialmediaapp/controllers/auth_controllers.dart';
import 'package:socialmediaapp/models/post_model.dart';
import 'package:socialmediaapp/models/story_model.dart';
import 'package:socialmediaapp/screens/comments_screen.dart';
import 'package:socialmediaapp/screens/drawer.dart';
import 'package:socialmediaapp/screens/inbox_screen.dart';
import 'package:socialmediaapp/screens/new_post_screen.dart';
import 'package:socialmediaapp/screens/search_result.dart';
import 'package:socialmediaapp/screens/story_selection.dart';
import 'package:socialmediaapp/screens/verification.dart';
import 'package:socialmediaapp/screens/view_post_screen.dart';
import 'package:socialmediaapp/screens/view_story.dart';
import 'package:socialmediaapp/utils/app_colors.dart';
import 'package:socialmediaapp/utils/app_constant.dart';
import 'package:socialmediaapp/utils/common_widget.dart';
import 'package:socialmediaapp/utils/fonts_utils.dart';
import 'package:socialmediaapp/utils/title_text.dart';

import '../controllers/post_controller.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  AuthControllers authController = Get.put(AuthControllers());

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    authController.getProfileData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: DrawerScreen(),
      body: HomeScreen(),
      bottomNavigationBar: _buildBottomNavBar(context),
      floatingActionButton: FloatingActionButton(
        shape: CircleBorder(),
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (c) {
            return CreatePostScreen();
          }));
        },
        child: Icon(
          Icons.add,
          color: Colors.white,
          size: 30,
        ),
        backgroundColor: AppColors.colorPrimary,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  Widget _buildBottomNavBar(BuildContext ctx) {
    return BottomAppBar(
      color: Colors.white,
      shadowColor: Colors.black,
      elevation: 80,
      shape: CircularNotchedRectangle(),
      notchMargin: 8.0,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
              icon: Image.asset("assets/images/nav_home.png"),
              onPressed: () {}),
          IconButton(
              icon: Image.asset(
                "assets/images/nav_user_gear.png",
                //  color: Colors.black,
              ),
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (c) {
                  return VerificationScreen();
                }));
              }),
          SizedBox(width: 20), // Space for FAB
          IconButton(
              // icon: Image.asset(
              //   "assets/images/nav_info.png",
              //   // color: Colors.black,
              // ),
              icon: Icon(
                Icons.chat_outlined,
                color: Colors.grey,
              ),
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (c) {
                  return InboxScreen();
                }));
              }),
          IconButton(
              icon: Image.asset(
                "assets/images/nav_user.png",
                // color: Colors.black,
              ),
              onPressed: () {}),
        ],
      ),
    );
  }
}

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();

  static Widget buildCategoryTabs(String selected, Function onSelected) {
    return Container(
      decoration: BoxDecoration(
          color: AppColors.greyLight, borderRadius: BorderRadius.circular(22)),
      padding: EdgeInsets.symmetric(horizontal: 8),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            buildCategoryTab('Commuter Stories', selected, onSelected),
            SizedBox(
              width: 5,
            ),
            buildCategoryTab('Missed Connection', selected, onSelected),
            SizedBox(
              width: 5,
            ),
            buildCategoryTab('Lost & Found', selected, onSelected),
            SizedBox(
              width: 5,
            ),
            buildCategoryTab('Transit Tips', selected, onSelected),
            SizedBox(
              width: 5,
            ),
            buildCategoryTab('Shoutouts', selected, onSelected),
          ],
        ),
      ),
    );
  }

  static Widget buildCategoryTab(String text, String selected, Function onTap) {
    return TextButton(
      onPressed: () {
        onTap(text);
      },
      child: TitleText(
          text: text,
          color: text == selected ? Colors.white : Colors.black,
          fontFamily: FontUtil.ROBOTO,
          fontWeight: FontWeight.w400),
      style: TextButton.styleFrom(
        backgroundColor: text == selected ? Colors.blueGrey : Colors.white,
      ),
    );
  }

  static Widget buildPost(BuildContext context, PostModel? postmodel,
      Function? onLike, Function onShare,
      {bool? isSelection, Function? onSelection}) {
    return GestureDetector(
      onTap: () {
        if (onSelection != null) {
          onSelection();
        } else
          Navigator.push(context, MaterialPageRoute(builder: (c) {
            return PostDetailScreen(
              postModel: postmodel,
            );
          }));
      },
      child: Card(
        color: Colors.white,
        elevation: 5,
        margin: EdgeInsets.all(10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              onTap: () {
                // Navigator.push(context, MaterialPageRoute(builder: (c) {
                //   return InboxScreen();
                // }));
              },
              leading: CircleAvatar(
                  backgroundImage: NetworkImage(AppConstant.person1ImageURL)),
              title: TitleText(
                  text: postmodel!.userName, fontWeight: FontWeight.bold),
              subtitle: Row(
                children: [
                  TitleText(text: postmodel!.userName, color: Colors.grey),
                  Icon(Icons.public_outlined, size: 16),
                ],
              ),
              // trailing: Icon(Icons.more_horiz_outlined),
            ),
            if (postmodel!.imageUrl.isNotEmpty)
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  postmodel.imageUrl,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: 200,
                ),
              ),
            // Padding(
            //   padding: EdgeInsets.all(10),
            //   child: TitleText(
            //       text: '😍😋😍 Samera and Others',
            //       fontWeight: FontWeight.bold),
            // ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              child: TitleText(
                  text: postmodel!.description ?? "", color: Colors.grey[700]),
            ),
            if (isSelection ?? true)
              Container(
                margin: EdgeInsets.all(5),
                height: 0.5,
                color: AppColors.greyDark,
              ),
            if (isSelection ?? true)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5),
                child: ButtonBar(
                  alignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        onLike!();
                      },
                      child: Row(
                        children: [
                          Icon(Icons.thumb_up_alt,
                              color: postmodel.isLiked
                                  ? Colors.blue
                                  : Colors.grey),
                          SizedBox(width: 5),
                          TitleText(text: postmodel!.likesCount.toString()),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (c) {
                          return CommentsScreen(
                            postId: postmodel.postId,
                          );
                        }));
                      },
                      child: Row(
                        children: [
                          Image.asset("assets/images/comments_icon.png"),
                          SizedBox(width: 5),
                          TitleText(
                              text: '${postmodel.commentsCount} Comments'),
                        ],
                      ),
                    ),
                    GestureDetector(
                        onTap: () {
                          onShare();
                        },
                        child: Image.asset("assets/images/share_icon.png")),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _HomeScreenState extends State<HomeScreen> {
  PostController postController = Get.put(PostController());
  String selectedCategory = "";
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      postController.getPosts();
    });
  }

  Future<void> _pickAndUploadStory(BuildContext context) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      File imageFile = File(pickedFile.path);
      postController.uploadStory(imageFile);
    }
  }

  Widget buildStoriesSection() {
    return Container(
      height: 100,
      margin: EdgeInsets.symmetric(vertical: 10),
      child: StreamBuilder<List<StoryModel>>(
        stream: postController.getStories(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            //return Center(child: Text('Error loading stories'));
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            // return Center(child: Text('No stories yet.'));
          }

          List<StoryModel> stories = snapshot.data!;

          return ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: stories.length + 1,
            itemBuilder: (context, index) {
              if (index == 0) {
                return GestureDetector(
                    onTap: () {
                      showRoundedOptionsDialog(context, () async {
                        await _pickAndUploadStory(context);
                        Navigator.pop(context);
                      }, () {
                        Navigator.push(context, MaterialPageRoute(builder: (c) {
                          return StorySelectionPost();
                        })).then((b) {
                          Navigator.pop(context);
                        });
                      });
                    },
                    child: buildStoryAvatar('Add Story', isAdd: true));
              } else {
                StoryModel story = stories[index - 1];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (c) {
                      return ViewStory(
                        url: story.imageUrl,
                        description: story.description,
                      );
                    }));
                  },
                  child: buildStoryAvatar(
                      story.userId == FirebaseAuth.instance.currentUser!.uid
                          ? 'Your Story'
                          : '${story.userName}',
                      imageUrl: story.imageUrl),
                );
              }

              // return Padding(
              //   padding: const EdgeInsets.all(8.0),
              //   child: Column(
              //     children: [
              //       CircleAvatar(
              //         radius: 40,
              //         backgroundImage: NetworkImage(story.imageUrl),
              //       ),
              //       SizedBox(height: 5),
              //       Text(story.userId == FirebaseAuth.instance.currentUser!.uid
              //           ? 'Your Story'
              //           : 'User ${story.userName}'),
              //     ],
              //   ),
              // );
            },
          );
        },
      ),

      //  ListView(
      //   scrollDirection: Axis.horizontal,
      //   children: [
      //     buildStoryAvatar('Add Story', isAdd: true),
      //
      //     buildStoryAvatar('Julien', imageUrl: AppConstant.person2ImageURL),
      //     buildStoryAvatar('Mariane', imageUrl: AppConstant.person3ImageURL),
      //     buildStoryAvatar('Samera', imageUrl: AppConstant.person1ImageURL),
      //     buildStoryAvatar('Julien', imageUrl: AppConstant.person2ImageURL),
      //     buildStoryAvatar('Mariane', imageUrl: AppConstant.person3ImageURL),
      //   ],
      // ),
    );
  }

  Widget buildStoryAvatar(String name, {String? imageUrl, bool isAdd = false}) {
    return Column(
      children: [
        Container(
          width: 80,
          height: 70,
          // color: Colors.amber,
          margin: EdgeInsets.only(right: 10),
          child: Stack(
            children: [
              Center(
                  child: Image.asset(isAdd
                      ? "assets/images/add_story_rectangle.png"
                      : "assets/images/user_online_ring.png")),
              Container(
                margin: EdgeInsets.all(5),
                child: Center(
                  child: CircleAvatar(
                    radius: 35,
                    backgroundColor: Colors.grey[300],
                    backgroundImage:
                        imageUrl != null ? NetworkImage(imageUrl) : null,
                    child: isAdd
                        ? Icon(Icons.add, size: 30, color: Colors.black)
                        : null,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 5),
        TitleText(
          text: name,
          fontSize: 14,
          fontWeight: FontWeight.w400,
          fontFamily: FontUtil.ROBOTO,
        )
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.backGroundColor,
        drawer: DrawerScreen(),
        appBar: AppBar(
          backgroundColor: AppColors.backGroundColor,
          title: TitleText(
              text: 'Home',
              fontSize: 22,
              fontFamily: FontUtil.ROBOTO,
              fontWeight: FontWeight.w500),
          centerTitle: true,
          actions: [
            IconButton(
                icon: Icon(Icons.search),
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (c) {
                    return SearchResult();
                  }));
                }),
          ],

          // leading:
          //     IconButton(icon: Icon(Icons.notifications_none), onPressed: () {}),
        ),
        body: Obx(
          () {
            return Container(
              margin: EdgeInsets.all(12),
              child: RefreshIndicator(
                onRefresh: () async {
                  postController.getPosts();
                },
                child: Column(
                  children: [
                    HomeScreen.buildCategoryTabs(selectedCategory, (value) {
                      selectedCategory = value;
                      postController.filterPost(value);
                    }),
                    buildStoriesSection(),
                    postController.isLoading.value
                        ? Expanded(
                            child: Center(
                              child: CircularProgressIndicator(),
                            ),
                          )
                        : (selectedCategory.isNotEmpty
                                ? postController.categoriesPost.isEmpty
                                : postController.postList.isEmpty)
                            ? Expanded(
                                child: Center(
                                child: Text("No Posts to show"),
                              ))
                            : Expanded(
                                child: ListView.builder(
                                itemCount: selectedCategory.isNotEmpty
                                    ? postController.categoriesPost.length
                                    : postController.postList.length,
                                itemBuilder: (context, index) {
                                  return HomeScreen.buildPost(
                                      context,
                                      selectedCategory.isNotEmpty
                                          ? postController.categoriesPost[index]
                                          : postController.postList[index], () {
                                    postController.likePost(
                                        selectedCategory.isNotEmpty
                                            ? postController
                                                .categoriesPost[index].postId
                                            : postController
                                                .postList[index].postId,
                                        index);
                                  }, () {
                                    postController.sharePost(selectedCategory
                                            .isNotEmpty
                                        ? postController.categoriesPost[index]
                                        : postController.postList[index]);
                                  });
                                },
                              )),
                  ],
                ),
              ),
            );
          },
        ));
  }
}
