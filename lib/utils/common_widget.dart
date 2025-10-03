import 'package:flutter/material.dart';
import 'package:socialmediaapp/utils/app_colors.dart';
import 'package:socialmediaapp/utils/fonts_utils.dart';
import 'package:socialmediaapp/utils/title_text.dart';

commonButton(String text, Function onTap,
    {String? icon,
    double? fontSize,
    Color? fillColor,
    Color? textColor,
    bool? isSmall,
    bool isBorder = false,
    bool isLoading = false,
    double? circularRadius}) {
  var border = Border.all(
      width: 1.5,
      color: isBorder ? AppColors.buttonBorderColor : Colors.transparent);
  return GestureDetector(
    onTap: () {
      if (!isLoading) onTap();
    },
    child: Container(
      width: double.infinity,
      padding: EdgeInsets.all(isSmall != null ? 8 : 15),
      decoration: BoxDecoration(
          color: fillColor ?? AppColors.colorPrimary,
          borderRadius: BorderRadius.circular(circularRadius ?? 25),
          border: border),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (icon != null)
            Container(
                margin: EdgeInsets.only(right: 10), child: Image.asset(icon)),
          isLoading
              ? CircularProgressIndicator()
              : TitleText(
                  text: text,
                  fontWeight: FontWeight.bold,
                  fontSize: fontSize ?? 16,
                  fontFamily: FontUtil.ROBOTO,
                  color: textColor ?? Colors.white),
        ],
      ),
    ),
  );
}

commonTextField(String hintText,
    {Color? fillColor,
    Color? color,
    TextInputType? keyboardType,
    bool? isPassword,
    TextEditingController? controller,
    int? maxlines,
    Widget? suffix,
    Function? onSubmit,
    Function? onChange}) {
  TextEditingController textEditingController =
      controller ?? TextEditingController();
  return TextField(
    onChanged: (value) {
      if (onChange != null) {
        onChange(value);
      }
    },
    controller: textEditingController,
    obscureText: isPassword ?? false,
    keyboardType: keyboardType ?? TextInputType.text,
    style: TextStyle(color: color),
    maxLines: maxlines,
    decoration: InputDecoration(
      suffixIcon: GestureDetector(
          onTap: () {
            if (onSubmit != null) {
              onSubmit(textEditingController.text);
              textEditingController.text = "";
            }
          },
          child: suffix),
      labelStyle: TextStyle(color: Colors.grey),
      fillColor: fillColor,
      filled: fillColor == null ? false : true,
      labelText: hintText,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
      ),
    ),
  );
}

commonTextFieldExpanded(String hintText,
    {Color? fillColor,
    Color? color,
    TextInputType? keyboardType,
    TextEditingController? controller,
    int? maxlines,
    bool? isPassword}) {
  return Expanded(
    child: TextField(
      controller: controller,
      obscureText: isPassword ?? false,
      keyboardType: keyboardType ?? TextInputType.text,
      style: TextStyle(color: color),
      maxLines: maxlines,
      decoration: InputDecoration(
        labelStyle: TextStyle(color: Colors.grey),
        fillColor: fillColor,
        filled: fillColor == null ? false : true,
        labelText: hintText,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    ),
  );
}

Widget buildTextField(
    {required IconData icon,
    required String hintText,
    TextEditingController? controller,
    Widget? suffix,
    bool isPassword = false}) {
  return TextField(
    obscureText: isPassword,
    controller: controller,
    decoration: InputDecoration(
      prefixIcon: Icon(icon, color: AppColors.darkOrange),
      suffixIcon: suffix,
      hintText: hintText,
      hintStyle: TextStyle(color: Colors.grey),
      filled: true,
      fillColor: AppColors.greyLight,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide.none,
      ),
    ),
  );
}

commonAppBar(String title, BuildContext context) {
  return AppBar(
    backgroundColor: Colors.transparent,
    automaticallyImplyLeading: false,
    title: Container(
      margin: EdgeInsets.only(top: 15),
      child: TitleText(
        text: title,
        fontSize: 24,
        fontWeight: FontWeight.w700,
      ),
    ),
    actions: [
      GestureDetector(
        onTap: () {},
        child: Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              color: AppColors.colorPrimary),
          margin: EdgeInsets.only(top: 12, right: 12),
          child: PopupMenuButton(
              child: Icon(
                Icons.menu,
                size: 30,
                color: Colors.white,
              ),
              itemBuilder: (l) {
                return [
                  PopupMenuItem(
                    child: TitleText(text: "Profile"),
                    onTap: () {
                      // Navigator.push(context,
                      //     MaterialPageRoute(builder: (context) {
                      //   return SettingScreen(
                      //     isProfile: true,
                      //   );
                      // }));
                    },
                  ),
                  PopupMenuItem(
                    child: TitleText(text: "Settings"),
                    onTap: () {
                      // Navigator.push(context,
                      //     MaterialPageRoute(builder: (context) {
                      //   return SettingScreen(
                      //     isProfile: false,
                      //   );
                      // }));
                    },
                  ),
                  PopupMenuItem(
                    child: TitleText(text: "Terms & Condition"),
                    onTap: () {
                      // Navigator.push(context,
                      //     MaterialPageRoute(builder: (context) {
                      //   return TermsAndConditionsScreen();
                      // }));
                    },
                  )
                ];
              }),
        ),
      )
    ],
  );
}

commonMainSearchBar(String s, String t) {
  return Container(
    padding: EdgeInsets.all(15),
    color: AppColors.colorPrimary,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 12,
        ),
        TitleText(
          text: s,
          color: Colors.white,
          fontSize: 22,
        ),
        SizedBox(
          height: 25,
        ),
        commonTextField(t,
            color: Colors.white,
            fillColor: const Color.fromARGB(29, 255, 255, 255)),
        SizedBox(
          height: 6,
        ),
      ],
    ),
  );
}

buildBackButton(BuildContext context) {
  return GestureDetector(
    onTap: () {
      Navigator.pop(context);
    },
    child: CircleAvatar(
      backgroundColor: Colors.white,
      child: Icon(Icons.arrow_back, color: Colors.black),
    ),
  );
}

void showRoundedOptionsDialog(
    BuildContext context, Function onTapAddStory, Function onTapShareFeed) {
  showDialog(
    context: context,
    builder: (context) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(Icons.image, color: Colors.blueGrey),
                title: Text('Gallery'),
                onTap: () {
                  onTapAddStory();
                },
              ),
              Divider(),
              ListTile(
                leading: Icon(Icons.history, color: Colors.blue),
                title: Text('Select from post'),
                onTap: () {
                  onTapShareFeed();
                },
              ),
            ],
          ),
        ),
      );
    },
  );
}
