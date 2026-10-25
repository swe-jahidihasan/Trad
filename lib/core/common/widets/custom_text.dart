import 'package:flutter/material.dart';
import 'package:trade_app/core/constants/colors.dart';

class CustomText extends StatelessWidget {
  const CustomText({
    super.key,
    this.fontSize = 14,
    this.fontWeight = FontWeight.w400,
    this.color = UColors.black,
    required this.text,
    this.textAlign = TextAlign.center,
    this.maxLines,
    this.overflow = TextOverflow.ellipsis,
    this.decoration, this.style,
  });
  final double fontSize;
  final TextStyle? style;
  final FontWeight fontWeight;
  final Color color;
  final String text;
  final TextAlign textAlign;
  final int? maxLines;
  final TextOverflow overflow;
  final TextDecoration? decoration;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      style: style,
    );
  }
}
