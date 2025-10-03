import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:socialmediaapp/utils/app_colors.dart';
import 'package:socialmediaapp/utils/app_constant.dart';
import 'package:socialmediaapp/utils/fonts_utils.dart';
import 'package:socialmediaapp/utils/title_text.dart';

class ProfileDashboardScreen extends StatefulWidget {
  String userId;
  ProfileDashboardScreen(this.userId);
  @override
  _ProfileDashboardScreenState createState() => _ProfileDashboardScreenState();
}

class _ProfileDashboardScreenState extends State<ProfileDashboardScreen> {
  int selectedTab = 0; // 0: Post Moderation, 1: Reports and Analytics

  List<Post> posts = [
    Post(
      imageUrl: AppConstant.post1ImageURL,
      description:
          "Lorem Ipsum is simply dummy text of the printing and typesetting industry",
      views: 10,
      likes: 100,
      comments: 498,
      shares: 89,
      isExpanded: false,
    ),
    Post(
      imageUrl: AppConstant.post1ImageURL,
      description:
          "Lorem Ipsum is simply dummy text of the printing and typesetting industry",
      views: 12,
      likes: 120,
      comments: 350,
      shares: 50,
      isExpanded: false,
    ),
  ];

  void toggleExpand(int index) {
    setState(() {
      posts[index].isExpanded = !posts[index].isExpanded;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {},
        ),
        title: TitleText(
            text: "Dashboard",
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.black),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          Container(
            margin: EdgeInsets.only(top: 40),
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
                color: AppColors.blueLight,
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(45),
                    topRight: Radius.circular(45))),
            child: Column(
              children: [
                // Profile Section
                Container(
                  padding: EdgeInsets.symmetric(vertical: 20),
                  // decoration: BoxDecoration(
                  //   color: Colors.greenAccent.shade100,
                  //   borderRadius: BorderRadius.only(
                  //     bottomLeft: Radius.circular(30),
                  //     bottomRight: Radius.circular(30),
                  //   ),
                  // ),
                  child: Column(
                    children: [
                      SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          TitleText(
                              text: "Dark_Emeralds   ",
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              fontFamily: FontUtil.ROBOTO),
                          // InkWell(
                          //   onTap: () {},
                          //   child: TitleText(
                          //       text: "Edit",
                          //       fontSize: 14,
                          //       color: Colors.black,
                          //       decoration: TextDecoration.underline),
                          // ),
                        ],
                      ),
                      TitleText(text: "DarkEmeralds69", color: Colors.black54),
                    ],
                  ),
                ),

                // Tab Bar
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: () => setState(() => selectedTab = 0),
                        child: TitleText(
                          text: "Post Moderation",
                          fontFamily: FontUtil.ROBOTO,
                          fontWeight: selectedTab == 0
                              ? FontWeight.bold
                              : FontWeight.normal,
                          fontSize: 16,
                          color:
                              selectedTab == 0 ? Colors.orange : Colors.black,
                        ),
                      ),
                      SizedBox(width: 20),
                      Text(
                        "|",
                        style: TextStyle(fontSize: 24, color: Colors.grey),
                      ),
                      SizedBox(width: 20),
                      GestureDetector(
                        onTap: () => setState(() => selectedTab = 1),
                        child: TitleText(
                          fontFamily: FontUtil.ROBOTO,
                          text: "Reports and Analytics",
                          fontWeight: selectedTab == 1
                              ? FontWeight.bold
                              : FontWeight.normal,
                          fontSize: 16,
                          color:
                              selectedTab == 1 ? Colors.orange : Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),

                selectedTab == 0
                    ? Expanded(child: GalleryScreen())
                    : Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12)),
                          child: ListView.builder(
                            padding: EdgeInsets.all(16),
                            itemCount: posts.length,
                            itemBuilder: (context, index) {
                              return PostCard(
                                post: posts[index],
                                onExpand: () => toggleExpand(index),
                              );
                            },
                          ),
                        ),
                      ),
              ],
            ),
          ),
          Align(
            alignment: Alignment.topCenter,
            child: Container(
              width: 80,
              height: 80,
              child: CircleAvatar(
                radius: 40,
                backgroundImage:
                    NetworkImage("https://i.pravatar.cc/150?img=3"),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class PostCard extends StatelessWidget {
  final Post post;
  final VoidCallback onExpand;

  PostCard({required this.post, required this.onExpand});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.only(bottom: 16),
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: 5,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(post.imageUrl,
                      width: 50, height: 50, fit: BoxFit.cover),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: TitleText(
                    text: post.description,
                    maxLines: 2,
                    //  overflow: TextOverflow.ellipsis,
                  ),
                ),
                IconButton(
                  icon: Icon(
                      post.isExpanded ? Icons.expand_less : Icons.expand_more),
                  onPressed: onExpand,
                ),
              ],
            ),
            if (post.isExpanded)
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                            child: PostStatCard(
                                icon: "assets/images/bar-graph.png",
                                label: "Post Views",
                                value: post.views)),
                        SizedBox(width: 10),
                        Expanded(
                            child: PostStatCard(
                                icon: "assets/images/heart_profile.png",
                                label: "Post Likes",
                                value: post.likes)),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                            child: PostStatCard(
                                icon: "assets/images/speech-bubble.png",
                                label: "Post Comments",
                                value: post.comments)),
                        SizedBox(width: 10),
                        Expanded(
                            child: PostStatCard(
                                icon: "assets/images/share.png",
                                label: "Post Share",
                                value: post.shares)),
                      ],
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class PostStatCard extends StatelessWidget {
  final String icon;
  final String label;
  final int value;

  PostStatCard({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 3)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(icon),
          SizedBox(height: 4),
          TitleText(text: label, fontSize: 12, color: Colors.black54),
          TitleText(
              text: value.toString(),
              fontSize: 16,
              fontWeight: FontWeight.bold),
        ],
      ),
    );
  }
}

class Post {
  String imageUrl;
  String description;
  int views;
  int likes;
  int comments;
  int shares;
  bool isExpanded;

  Post({
    required this.imageUrl,
    required this.description,
    required this.views,
    required this.likes,
    required this.comments,
    required this.shares,
    this.isExpanded = false,
  });
}

class GalleryScreen extends StatelessWidget {
  const GalleryScreen({super.key});

  final List<String> imageUrls = const [
    'https://s3-alpha-sig.figma.com/img/a4ec/91e9/d29805264906d16d421bf58700f049e2?Expires=1739145600&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=WbQrcGtvFyPq1iBpy9IzjEUzJvKqPTV7NlU37dOprsD52GbIw-sWTUR3INo8AmXagI~EzT4LDkJAcZ7iC77vmIpPFZqAVrBvWHAlsWIv77CSMKDqQD269MKI4eWIO7~tbXYTF4vvSWb8UAdpJsX~ZI-lQcmlJciB5qW3q6gFDBRLDV0mB1nwdLQDvYwj3EHP9ETuy8NJR-mmvjGAXq768lIsAbzV7cO75eXHSckxR0Nkkg7qtQgyEuP6D~EmGp9DATZR~faSekbz4ZULJqnOuBYM0lNH4mmlkpX3a-rEoB71XQJTOh1hEfAWuwtJuCPAjScZLP7qrexh6giL0RJDKw__',
    'https://s3-alpha-sig.figma.com/img/958f/1d84/e18c324eb51fd989810a7afb4a9b9ccf?Expires=1739145600&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=C-u9R-7HTZEaI6DbIrdb2kWAy6pYpdI~JEYsk9CYEF2ck72V0ntCArGJAeSfrNCXd~~~ONcaga4IWNupC09g2fZS4wRXJAlkLRMU9XZEYhBkZwSBnLBhXK400AyOueOfND1T-gCvX5jXBwdCcxmaSgu0DM1T6GF0Cv5oJbEZRBKS5TCi8bofOVYB6QxHDmbeMo-rw-kEIm4cRZZMgFcPT8HERhFf7ELiUDCEDcboZcLQIueIMqGhwDvXfCj~ZZgTzSJIDjzBFMmGQfNbjYRZJwYkXKYzCcPje1Gb~UJvMIOhjx5JgU8gOzc28SAy6CwtemkgQ4pXH5NaZCfGGbUcsw__',
    'https://s3-alpha-sig.figma.com/img/c25f/9f65/8b97ed5ec22dcea5e46fbfa2ec379a95?Expires=1739145600&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=Pz6cWKf5~jFnT6YeuVDeN2yXbqrGcDU46jMfJCLu26WL5jyHJcEJYwGq9NyqIpl9kDtHWdfjPotz0OdWjan~MUu0Q7ig0PfLucct9Ya-Fl-SQQrTi4cSZawYMabahfYxvxZgBm9a1Ib0qfcGnMw1vIIfopVSxOtgEFeHY6MH1PdKcnPZajML45U8VFfoNL2CkLYuKyzdeJBlauRTMhdybXF7rJZt8I611XbKFKO6ln1rBz~4aM9UYAIvNa5FAaD1Fo0Fu3aU4HkkkkT1EhBO9g5GlWqk0uEAYTawHLEe0AkXqNcVM98NKe0Ei~woo1pilHNpSOgmw2A9NXD3SEd3Iw__',
    'https://s3-alpha-sig.figma.com/img/e32b/1270/eb64c08b5582f180b4f9aac6a6f2cdf9?Expires=1739145600&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=QC01Cfne5NJ3YsLqWK~s5X1FKrTmI4VPu~9UyHD8QvagCLjcCGBJ4U1fI2bayQ4nNX4aiFhwKFZH0mD3OULZPc2fQIPa5cQdIGCaR1JStb5LjjPtvG291RJLMhVVXtfU4-GyxnSOX1iVRRzEfyuAKyh4JSsT3lVB9nCXQ3zGPRDqMXpGka6OTXCLe71HRVaSR1LYWNxqT1xX25VmqekVQ~RuV3cNRV3qSVSEa4-4HhuUKC0KO7jgCS4RapJbFGYCkla1L6Ibd7V3Oh~Kvc4W5hA8v4nZBS0jQ5svg88-A17nZ1KqkCEu5RGPF~D8-C2cNCH2l2lPsC26d9OgfyxkZg__',
    'https://s3-alpha-sig.figma.com/img/4cb4/0576/3e6f71ba8913dea2e8a2b76c2d89a59b?Expires=1739145600&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=iDEs13EaY4qcuUADIpQNDqUnMpKEO5U5NDKpH5u522fxLgt5xOwgJeGQLz1pBoaDSP-E6R4nEBsozdotHJ2IiqdeB3Ub24JYbhCdptEsnomP7ax8a6mRyeZtpLhI0A3IPF92k~bZjjTIesgxoJxjBDHkUSI2ral0oZKnlMjX6d9JBuYC92dF7kIn~61Cs19KmHkh6v-6az9TlhDdtqdx4EX2aMF-1Tvrb25kEsRRvlLv-MocSfDA5hlsQOjNVLGubQF9pCD9pV7oyYTDL4IApopd6Fa4vf~Hf2Ba5G7qA5Mm7jbqImO1BR8RHRJu00AexYZINuf-9jY4JPMlzD6o4g__',
    'https://s3-alpha-sig.figma.com/img/4cb4/0576/3e6f71ba8913dea2e8a2b76c2d89a59b?Expires=1739145600&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=iDEs13EaY4qcuUADIpQNDqUnMpKEO5U5NDKpH5u522fxLgt5xOwgJeGQLz1pBoaDSP-E6R4nEBsozdotHJ2IiqdeB3Ub24JYbhCdptEsnomP7ax8a6mRyeZtpLhI0A3IPF92k~bZjjTIesgxoJxjBDHkUSI2ral0oZKnlMjX6d9JBuYC92dF7kIn~61Cs19KmHkh6v-6az9TlhDdtqdx4EX2aMF-1Tvrb25kEsRRvlLv-MocSfDA5hlsQOjNVLGubQF9pCD9pV7oyYTDL4IApopd6Fa4vf~Hf2Ba5G7qA5Mm7jbqImO1BR8RHRJu00AexYZINuf-9jY4JPMlzD6o4g__',
    'https://s3-alpha-sig.figma.com/img/e32b/1270/eb64c08b5582f180b4f9aac6a6f2cdf9?Expires=1739145600&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=QC01Cfne5NJ3YsLqWK~s5X1FKrTmI4VPu~9UyHD8QvagCLjcCGBJ4U1fI2bayQ4nNX4aiFhwKFZH0mD3OULZPc2fQIPa5cQdIGCaR1JStb5LjjPtvG291RJLMhVVXtfU4-GyxnSOX1iVRRzEfyuAKyh4JSsT3lVB9nCXQ3zGPRDqMXpGka6OTXCLe71HRVaSR1LYWNxqT1xX25VmqekVQ~RuV3cNRV3qSVSEa4-4HhuUKC0KO7jgCS4RapJbFGYCkla1L6Ibd7V3Oh~Kvc4W5hA8v4nZBS0jQ5svg88-A17nZ1KqkCEu5RGPF~D8-C2cNCH2l2lPsC26d9OgfyxkZg__',
    'https://s3-alpha-sig.figma.com/img/e32b/1270/eb64c08b5582f180b4f9aac6a6f2cdf9?Expires=1739145600&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=QC01Cfne5NJ3YsLqWK~s5X1FKrTmI4VPu~9UyHD8QvagCLjcCGBJ4U1fI2bayQ4nNX4aiFhwKFZH0mD3OULZPc2fQIPa5cQdIGCaR1JStb5LjjPtvG291RJLMhVVXtfU4-GyxnSOX1iVRRzEfyuAKyh4JSsT3lVB9nCXQ3zGPRDqMXpGka6OTXCLe71HRVaSR1LYWNxqT1xX25VmqekVQ~RuV3cNRV3qSVSEa4-4HhuUKC0KO7jgCS4RapJbFGYCkla1L6Ibd7V3Oh~Kvc4W5hA8v4nZBS0jQ5svg88-A17nZ1KqkCEu5RGPF~D8-C2cNCH2l2lPsC26d9OgfyxkZg__',
    'https://s3-alpha-sig.figma.com/img/4cb4/0576/3e6f71ba8913dea2e8a2b76c2d89a59b?Expires=1739145600&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=iDEs13EaY4qcuUADIpQNDqUnMpKEO5U5NDKpH5u522fxLgt5xOwgJeGQLz1pBoaDSP-E6R4nEBsozdotHJ2IiqdeB3Ub24JYbhCdptEsnomP7ax8a6mRyeZtpLhI0A3IPF92k~bZjjTIesgxoJxjBDHkUSI2ral0oZKnlMjX6d9JBuYC92dF7kIn~61Cs19KmHkh6v-6az9TlhDdtqdx4EX2aMF-1Tvrb25kEsRRvlLv-MocSfDA5hlsQOjNVLGubQF9pCD9pV7oyYTDL4IApopd6Fa4vf~Hf2Ba5G7qA5Mm7jbqImO1BR8RHRJu00AexYZINuf-9jY4JPMlzD6o4g__',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: MasonryGridView.builder(
        gridDelegate: const SliverSimpleGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
        ),
        itemCount: imageUrls.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(4.0),
            child: Stack(
              alignment: Alignment.topRight,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(imageUrls[index]),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: PopupMenuButton<String>(
                    onSelected: (value) {
                      if (value == 'Edit') {
                        // Handle Edit
                      } else if (value == 'Share') {
                        // Handle Share
                      }
                    },
                    itemBuilder: (context) => [
                      const PopupMenuItem(
                        value: 'Edit',
                        child: Text('Edit'),
                      ),
                      const PopupMenuItem(
                        value: 'Share',
                        child: Text('Share'),
                      ),
                    ],
                    icon: const Icon(Icons.more_vert, color: Colors.white),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
