import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';

class PrimaryButton extends StatelessWidget {
  final String text;
  final double width;
  final double height;
  final VoidCallback onPressed;

  const PrimaryButton({
    Key? key,
    required this.text,
    this.width = 320,
    this.height = 50.0,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        
        onPressed();
      },
      child: AnimationAllDirection(
        direction: Direction.down,
        howFar: 500.h,
        delay: 400,
        child: Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            color: MainColors.primaryColor, // Orange button color
            borderRadius: BorderRadius.circular(22.r),
            boxShadow: [
              BoxShadow(
                color: Color.fromARGB(255, 255, 174, 0), // Sharp yellow shadow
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
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}


