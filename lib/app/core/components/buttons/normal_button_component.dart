import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';

class NormalButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Color color1;
  final Color color2;
  final Color shadowColor;
  final String? icon;
  final double? width;
  final double? height;
  final double? iconHeight;

  const NormalButton({
    Key? key,
    required this.text,
    required this.onPressed,
    this.color1 = const Color.fromARGB(255, 255, 169, 83), // Default button color
    this.color2 = MainColors.primaryColor, // Default button color
    this.shadowColor =const Color.fromARGB(255, 199, 111, 24), // Default button color
    this.icon,
    this.width,
    this.height,
    this.iconHeight,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    

    return GestureDetector(
      onTap: onPressed, // Handle button press
      child: Container(
        width: width ?? 150.w, // Default width
        height: height ?? 62.h, // Default height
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
                fontFamily: FontsFamilyAssetsConstants.bold,
                color: Colors.white,
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            if (icon != null) ...[
              Padding(
                padding:  EdgeInsets.symmetric(horizontal: 10.w),
                child: SvgPicture.asset(
                  height: iconHeight,
                  icon!,
                  color: Colors.white,
                ),
              ),
              SizedBox(width: 0), // Space between icon and text
            ],
          ],
        ),
      ),
    );
  }
}
