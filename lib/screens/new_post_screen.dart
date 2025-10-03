import 'dart:io';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:image_picker/image_picker.dart';
import 'package:socialmediaapp/controllers/post_controller.dart';
import 'package:socialmediaapp/screens/main_screen.dart';
import 'package:socialmediaapp/utils/app_colors.dart';
import 'package:socialmediaapp/utils/common_widget.dart';
import 'package:socialmediaapp/utils/fonts_utils.dart';
import 'package:socialmediaapp/utils/title_text.dart';

class CreatePostScreen extends StatefulWidget {
  @override
  _CreatePostScreenState createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  String? selectedTransitType;
  String? selectedPostType;
  DateTime selectedDate = DateTime.now();
  TimeOfDay selectedTime = TimeOfDay.now();
  File? _imageFile;
  final ImagePicker _picker = ImagePicker();
  PostController postController = Get.put(PostController());

  TextEditingController routeController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: selectedTime,
    );
    if (picked != null && picked != selectedTime) {
      setState(() {
        selectedTime = picked;
      });
    }
  }

  // Function to pick image
  Future<void> _pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _imageFile = File(pickedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: TitleText(
              text: 'Create Post',
              fontSize: 22,
              fontFamily: FontUtil.ROBOTO,
              fontWeight: FontWeight.w500),
          centerTitle: true,
        ),
        body: Obx(() {
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: ListView(
              //  crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () {
                    _pickImage();
                  },
                  child: Container(
                    height: 180,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.orangeLight,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: _imageFile != null
                        ? Image.file(_imageFile!, height: 180)
                        : Icon(Icons.add, size: 50, color: Colors.white),
                  ),
                ),
                TextButton(
                  onPressed: () {},
                  child: TitleText(
                      text: 'Image (Optional)',
                      color: Colors.green,
                      fontSize: 14),
                ),
                SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8)),
                    labelText: 'Select Post Type',
                  ),
                  items: [
                    'Missed Connection',
                    'Commuter Stories',
                    'Lost & Found',
                    'Transit Tips',
                    'Shoutouts',
                  ]
                      .map((type) => DropdownMenuItem(
                          value: type, child: TitleText(text: type)))
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedPostType = value;
                    });
                  },
                ),
                SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8)),
                    labelText: 'Select Transit Tips',
                  ),
                  items: ['Bus', 'Subway']
                      .map((type) => DropdownMenuItem(
                          value: type, child: TitleText(text: type)))
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedTransitType = value;
                    });
                  },
                ),
                SizedBox(height: 10),
                // TextField(
                //   decoration: InputDecoration(
                //     border:
                //         OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                //     labelText: 'Route / Line',
                //   ),
                // ),
                Row(
                  children: [
                    commonTextFieldExpanded("Route / Line",
                        controller: routeController),
                  ],
                ),

                SizedBox(height: 10),
                // Row(
                //   children: [
                //     Expanded(
                //       flex: 4,
                //       child: TitleText(
                //         text: "    Date and Time",
                //         fontSize: 18,
                //         fontFamily: FontUtil.ROBOTO,
                //       ),
                //     ),
                //     SizedBox(width: 4),
                //     Expanded(
                //       flex: 6,
                //       child: Container(
                //         padding: EdgeInsets.all(12),
                //         decoration: BoxDecoration(
                //             color: AppColors.white,
                //             borderRadius: BorderRadius.circular(22)),
                //         child: Row(
                //           children: [
                //             TitleText(
                //               text: "1/8/2025",
                //               fontSize: 18,
                //               fontFamily: FontUtil.ROBOTO,
                //             ),
                //             TitleText(
                //               text: "  | ",
                //               fontSize: 18,
                //               fontFamily: FontUtil.ROBOTO,
                //             ),
                //             TitleText(
                //               text: "06:30 PM",
                //               fontSize: 18,
                //               fontFamily: FontUtil.ROBOTO,
                //             )
                //           ],
                //         ),
                //       ),
                //     ),

                //   ],
                // ),
                SizedBox(height: 10),
                // TextField(
                //   maxLines: 3,
                //   decoration: InputDecoration(
                //     border: OutlineInputBorder(
                //         borderRadius: BorderRadius.circular(8)),
                //     hintText: 'Describe Your Moment...',
                //   ),
                // ),
                Row(
                  children: [
                    commonTextFieldExpanded("Describe Your Moment...",
                        maxlines: 3, controller: descriptionController),
                  ],
                ),
                SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: commonButton("Post", () async {
                        if (selectedTransitType == null) {
                          Fluttertoast.showToast(msg: "Select Transit Tips");

                          return;
                        } else if (selectedPostType == null) {
                          Fluttertoast.showToast(msg: "Select Post Type");

                          return;
                        } else if (routeController.text.isEmpty) {
                          Fluttertoast.showToast(msg: "Add Route/Line");
                          return;
                        } else if (descriptionController.text.isEmpty) {
                          Fluttertoast.showToast(msg: "Add Description");
                          return;
                        } else {
                          bool result = await postController.createPost(
                              description: descriptionController.text,
                              transitType: selectedTransitType ?? "",
                              postType: selectedPostType ?? "",
                              route: routeController.text,
                              imageFile: _imageFile);

                          if (result) {
                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => MainScreen()),
                              (Route<dynamic> route) => false,
                            );
                          }
                        }
                      },
                          textColor: Colors.white,
                          fillColor: AppColors.colorPrimary,
                          isLoading: postController.isLoading.value,
                          circularRadius: 15),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: commonButton("Cancel", () {
                        Navigator.pop(context);
                      },
                          textColor: Colors.white,
                          fillColor: AppColors.darkOrange,
                          circularRadius: 15),
                    ),
                  ],
                ),
              ],
            ),
          );
        }));
  }
}
