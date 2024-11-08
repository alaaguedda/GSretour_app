import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class placeHolderText extends StatelessWidget {
  final String text;
  final double fontSize;
  final Color color;
  final FontWeight fontWeight;
  final String fontFamily;
  final TextAlign textAlign; // Add this line

  const placeHolderText({
    Key? key,
    required this.text,
    required this.fontSize,
    required this.fontFamily,
    this.color = Colors.black,
    this.fontWeight = FontWeight.normal,
    this.textAlign = TextAlign.start, // Default alignment
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign, // Apply text alignment
      style: TextStyle(
        fontSize: fontSize.sp,
        color: color,
        fontWeight: fontWeight,
        fontFamily: fontFamily,
      ),
    );
  }
}
