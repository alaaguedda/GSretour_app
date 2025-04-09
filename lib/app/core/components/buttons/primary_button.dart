import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';

class PrimaryButton extends StatelessWidget {
  final String text;
  final double width;
  final double height;
  final Color color;
  final Color shadeColor;
  final Color textcolor;
  final VoidCallback onPressed;
  final bool isAnimation; // New optional parameter to control animation

  const PrimaryButton({
    Key? key,
    required this.text,
    this.width = 320,
    this.height = 50.0,
    this.color = MainColors.primaryColor,
    this.shadeColor = MainColors.shadeColor,
    this.textcolor = Colors.white,
    required this.onPressed,
    this.isAnimation = true, // Default to true, animation enabled
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // If isAnimation is true, apply the animation, otherwise just show the button.
    Widget buttonContent = Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color, // Orange button color
        borderRadius: BorderRadius.circular(22.r),
        boxShadow: [
          BoxShadow(
            color: shadeColor, // Sharp yellow shadow
            offset: const Offset(0, 4), // Offset for the shadow
            blurRadius: 0, // No blur for sharp shadow
          ),
        ],
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        style: TextStyle(
          fontFamily: FontsFamilyAssetsConstants.extraBold,
          fontSize: 20.sp,
          fontWeight: FontWeight.bold,
          color: textcolor,
        ),
      ),
    );

    if (isAnimation) {
      return GestureDetector(
        onTap: () {
          onPressed();
        },
        child: AnimationAllDirection(
          direction: Direction.down,
          howFar: 500.h,
          delay: 400,
          child: buttonContent,
        ),
      );
    } else {
      return GestureDetector(
        onTap: () {
          onPressed();
        },
        child: buttonContent, // No animation, just show the button
      );
    }
  }
}
