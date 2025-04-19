import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/services.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';

class CustomTextField extends StatefulWidget {
  final String labelText;
  final TextInputType keyboardType;
  final bool obscureText;
  final TextInputAction textInputAction;
  final Function(String)? onChanged;
  final int? maxLength;
  final String? initialValue;
  final bool isRequired; // 👈 New parameter

  const CustomTextField({
    Key? key,
    required this.labelText,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.textInputAction = TextInputAction.done,
    this.onChanged,
    this.maxLength,
    this.initialValue,
    this.isRequired = false, // 👈 Default is false
  }) : super(key: key);

  @override
  _CustomTextFieldState createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final label = widget.isRequired
        ? '${widget.labelText} (*)' // 👈 Add star if required
        : widget.labelText;

    return TextField(
      controller: _controller,
      style: TextStyle(
        fontFamily: FontsFamilyAssetsConstants.bold,
        fontSize: 18.sp,
        color: Colors.black,
      ),
      keyboardType: widget.keyboardType,
      obscureText: widget.obscureText,
      textInputAction: widget.textInputAction,
      onChanged: widget.onChanged,
      maxLength: widget.maxLength,
      inputFormatters: widget.keyboardType == TextInputType.number
          ? [FilteringTextInputFormatter.digitsOnly]
          : null,
      decoration: InputDecoration(
        labelText: label,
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
        counterText: "",
      ),
    );
  }
}


