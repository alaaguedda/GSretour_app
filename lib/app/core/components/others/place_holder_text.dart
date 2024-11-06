import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class placeHolderText extends StatelessWidget {
  final String text;
  final double fontSize;
  final Color color;
  final FontWeight fontWeight;
  
  final String fontFamily;

  const placeHolderText({
    Key? key,
    required this.text,
    required this.fontSize, // Font size is now required
    required this.fontFamily, // Font family is now required
    this.color = Colors.black, // Default text color
    this.fontWeight = FontWeight.normal, // Default font weight
     // Default text alignment
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
      
      text,
      
      style: TextStyle(
        fontSize: fontSize.sp, // Responsive font size
        color: color,
        fontWeight: fontWeight,
        fontFamily: fontFamily,
      ),
    );
  }
}
