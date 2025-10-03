import 'dart:ui';

import 'package:flutter/material.dart';

class AppColors {
  static Color blueDark = fromHex("#130073");
  static Color grey = fromHex("#F3F1FD");
  static Color greyLight = fromHex("#F5F5F5");

  static Color greyDark = fromHex("#9E9898");

  static Color greenLight = fromHex("#00C49A");
  static Color green = fromHex("#00C49A");
  static Color white = fromHex("#FFFFFF");

  static Color darkOrange = fromHex("#FF9900");
  static Color orangeLight = fromHex("#FFE3B8");

  static Color blueLight = fromHex("#DEFFF8");

  static Color colorPrimary = green;
  static Color backGroundColor = Colors.white;

  static const Color colorPrimaryText = Colors.black;
  static Color colorActionText = greenLight;

  static Color buttonBorderColor = greyDark;

  static Color fromHex(String hexString) {
    final buffer = StringBuffer();
    if (hexString.length == 6 || hexString.length == 7) buffer.write('ff');
    buffer.write(hexString.replaceFirst('#', ''));
    return Color(int.parse(buffer.toString(), radix: 16));
  }
}
