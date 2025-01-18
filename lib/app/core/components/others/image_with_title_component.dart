import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';

class ImageWithTitleComponent extends StatelessWidget {
  final String svgPath; // Path to the image
  final String title; // Title text
  final double borderRadius; // Border radius for the container
  final Color containerColor; // Color for the bottom row container
  final double shadowOpacity; // Shadow opacity

  ImageWithTitleComponent({
    Key? key,
    required this.svgPath,
    required this.title,
    this.borderRadius = 30,
    this.containerColor = MainColors.primaryColor, // Default orange
    this.shadowOpacity = 0.2, // Default shadow opacity
  }) : super(key: key);

  void _showImagePopup(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AnimatedDialog(
        svgPath: svgPath,
        borderRadius: borderRadius,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _showImagePopup(context), // Show the image popup on tap
      child: Container(
        height: 200.h, // Adjust height as needed
        width: 360.w, // Adjust width as needed
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(borderRadius.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(shadowOpacity),
              offset: Offset(0, 4), // Shadow position
              blurRadius: 6, // Shadow blur
            ),
          ],
        ),
        child: Column(
          children: [
            // Top 70% Image
            Expanded(
              flex: 7, // 70% of the container
              child: ClipRRect(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(borderRadius.r),
                  topRight: Radius.circular(borderRadius.r),
                ),
                child: Image.asset(
                  svgPath,
                  fit: BoxFit.cover, // Ensures the image fills the width
                  width: double.infinity,
                  height: double.infinity,
                ),
              ),
            ),
            // Bottom 30% Row with text
            Expanded(
              flex: 3, // 30% of the container
              child: Container(
                decoration: BoxDecoration(
                  color: containerColor,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(borderRadius.r),
                    bottomRight: Radius.circular(borderRadius.r),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                        fontFamily: FontsFamilyAssetsConstants.extraBold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AnimatedDialog extends StatefulWidget {
  final String svgPath;
  final double borderRadius;

  const AnimatedDialog({
    Key? key,
    required this.svgPath,
    required this.borderRadius,
  }) : super(key: key);

  @override
  _AnimatedDialogState createState() => _AnimatedDialogState();
}

class _AnimatedDialogState extends State<AnimatedDialog> with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(milliseconds: 200),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 0.0, end: 1.25).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOut,
      ),
    );
    _controller.forward(); // Start the animation
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: GestureDetector(
          onTap: () => Navigator.of(context).pop(), // Close the popup on tap
          child: ClipRRect(
            borderRadius: BorderRadius.circular(widget.borderRadius), // Add border radius
            child: InteractiveViewer(
              clipBehavior: Clip.none,
              minScale: 0.5,
              maxScale: 4.0,
              child: Image.asset(
                widget.svgPath,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
