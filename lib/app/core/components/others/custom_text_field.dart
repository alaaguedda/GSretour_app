import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/services.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';

class CustomTextField extends StatelessWidget {
  final String labelText;
  final TextInputType keyboardType;
  final bool obscureText;
  final TextInputAction textInputAction;
  final Function(String)? onChanged;
  final int? maxLength;

  CustomTextField({
    required this.labelText,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.textInputAction = TextInputAction.done,
    this.onChanged,
    this.maxLength, // Default is null (infinite characters)
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      style: TextStyle(
        fontFamily: FontsFamilyAssetsConstants.bold,
        fontSize: 18.sp,
        color: Colors.black,
      ),
      keyboardType: keyboardType,
      obscureText: obscureText,
      textInputAction: textInputAction,
      onChanged: onChanged,
      maxLength: maxLength, // Limits max characters
      inputFormatters: keyboardType == TextInputType.number
          ? [FilteringTextInputFormatter.digitsOnly] // Only allows digits
          : null,
      decoration: InputDecoration(
        labelText: labelText,
        labelStyle: TextStyle(
          fontFamily: FontsFamilyAssetsConstants.bold,
          color: Colors.grey,
          fontSize: 18.sp,
        ),
        border: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.grey),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: Colors.orange),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: Colors.grey),
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 20.h),
        counterText: "", // Hides default character counter
      ),
    );
  }
}
