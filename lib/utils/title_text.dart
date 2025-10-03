import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:socialmediaapp/utils/app_colors.dart';
import 'package:socialmediaapp/utils/fonts_utils.dart';

class TitleText extends StatelessWidget {
  TitleText(
      {Key? key,
      required this.text,
      this.fontSize = 14.0,
      this.color = AppColors.colorPrimaryText,
      this.margin,
      this.textAlign = TextAlign.start,
      this.textDirection,
      this.fontFamily = "",
      this.maxLines = 10,
      this.fontWeight = FontWeight.normal,
      this.isUpperCase = false,
      this.performTranslation = true,
      this.decoration,
      this.decorationColor})
      : super(key: key);

  final String text;
  final double fontSize;
  final Color? color;
  final EdgeInsets? margin;
  final TextAlign textAlign;
  final TextDirection? textDirection;
  final String fontFamily;
  final FontWeight? fontWeight;
  final int? maxLines;
  final bool isUpperCase;
  final bool? performTranslation;
  final TextDecoration? decoration;
  final Color? decorationColor;

  @override
  Widget build(BuildContext context) {
    TextStyle textStyle = const TextStyle();
    if (fontFamily.contains(FontUtil.ROBOTO)) {
      textStyle = GoogleFonts.roboto(
          fontSize: fontSize,
          fontWeight: fontWeight,
          color: color,
          decoration: decoration,
          decorationColor: decorationColor);
    } else if (fontFamily.contains(FontUtil.OPENSANS)) {
      textStyle = GoogleFonts.openSans(
          fontSize: fontSize,
          fontWeight: fontWeight,
          color: color,
          decoration: decoration,
          decorationColor: decorationColor);
    } else {
      textStyle = TextStyle(
          fontSize: fontSize,
          fontWeight: fontWeight,
          color: color,
          decoration: decoration,
          decorationColor: decorationColor);
    }

    String title = text;
    // performTranslation == true ? text.tr() : text;
    title = isUpperCase ? title.toUpperCase() : title;
    Widget child = Text(
      title,
      softWrap: true,
      maxLines: maxLines,
      overflow: TextOverflow.ellipsis,
      textAlign: textAlign,
      textDirection: textDirection,
      style: textStyle,
    );

    if (margin != null) child = Padding(padding: margin!, child: child);

    return child;
  }
}
