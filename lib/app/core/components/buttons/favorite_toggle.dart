import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lottie/lottie.dart';
import 'package:raynaa_app/app/core/constants/animation_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';

class FavoriteToggle extends StatefulWidget {
  @override
  _FavoriteToggleState createState() => _FavoriteToggleState();
}

class _FavoriteToggleState extends State<FavoriteToggle> {
  bool isFavorite = false;
  bool isAnimating = false;

  // Define consistent sizes for both the icon and animation
  final double buttonSize = 30.w;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (isFavorite) {
          // If already favorited, revert to the unfilled heart
          setState(() {
            isFavorite = false;
          });
        } else {
          // If not favorited, start animation and show the filled heart immediately
          setState(() {
            isFavorite = true; // Update heart immediately
            isAnimating = true;
          });

          // Stop animation after it completes
          Future.delayed(Duration(milliseconds: 800), () {
            setState(() {
              isAnimating = false;
            });
          });
        }
      },
      child: Container(
        width: buttonSize,
        height: buttonSize,
        alignment: Alignment.center,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Lottie animation (visible only when animating)
            if (isAnimating)
              Lottie.asset(
                AnimationAssetsConstants.pop,
                width: buttonSize,
                height: buttonSize,
                repeat: false,
                fit: BoxFit.contain,
              ),
            // SVG icons (filled or unfilled heart)
            SvgPicture.asset(
              isFavorite
                  ? IconsConstatns.heartFilled // Filled heart when favorited
                  : IconsConstatns.favorite,   // Empty heart when not favorited
              width: buttonSize,
              height: buttonSize,
              fit: BoxFit.contain,
            ),
          ],
        ),
      ),
    );
  }
}
