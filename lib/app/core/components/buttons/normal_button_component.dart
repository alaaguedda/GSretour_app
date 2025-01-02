import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';

class NormalButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Color color1;
  final Color color2;
  final Color shadowColor;
  final IconData? icon;
  final double? width;
  final double? height;

  const NormalButton({
    Key? key,
    required this.text,
    required this.onPressed,
    this.color1 = Colors.blue, // Default button color
    this.color2 = Colors.blue, // Default button color
    this.shadowColor = Colors.blue, // Default button color
    this.icon,
    this.width,
    this.height,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    

    return GestureDetector(
      onTap: onPressed, // Handle button press
      child: Container(
        width: width ?? 150.w, // Default width
        height: height ?? 50, // Default height
        alignment: Alignment.center,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [color1, color2], // Gradient from right to left
            begin: Alignment.centerRight,
            end: Alignment.centerLeft,
          ),
          borderRadius: BorderRadius.circular(30.r), // Rounded corners
          boxShadow: [
            BoxShadow(
              color: shadowColor, // Slightly darker shadow
              offset: Offset(0, 4), // Sharp shadow offset
              blurRadius: 0,
              
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            
            Text(
              text,
              style: TextStyle(
                fontFamily: FontsFamilyAssetsConstants.extraBold,
                color: Colors.white,
                fontSize: 17.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            if (icon != null) ...[
              Icon(
                icon,
                color: Colors.white,
              ),
              SizedBox(width: 8), // Space between icon and text
            ],
          ],
        ),
      ),
    );
  }
}
