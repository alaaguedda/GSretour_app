import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';

class CustomTextField extends StatelessWidget {
  final String labelText; // Text for the label

  final TextInputType keyboardType;
  final bool obscureText;
  final TextInputAction textInputAction;
  final Function(String)? onChanged;

  CustomTextField({
    required this.labelText,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.textInputAction = TextInputAction.done,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      style: TextStyle(
        fontFamily: FontsFamilyAssetsConstants
            .bold, // Change font family for the text input
        fontSize: 18.sp, // Adjust font size if needed
        color: Colors.black, // You can customize the text color here
      ),
      keyboardType: keyboardType,
      obscureText: obscureText,
      textInputAction: textInputAction,
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: labelText, // The label text that is always shown
        labelStyle: TextStyle(
          fontFamily: FontsFamilyAssetsConstants.bold,
          color: Colors.grey, // Grey color for the label
          fontSize: 18.sp,
        ),
        border: OutlineInputBorder(
          borderSide: BorderSide(
            color: Colors.grey, // Default border color (grey)
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(
            color:
                Colors.orange, // Orange border color when the field is focused
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(
            color:
                Colors.grey, // Grey border color when the field is not focused
          ),
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 20.h),
      ),
    );
  }
}
