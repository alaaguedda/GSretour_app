import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:raynaa_app/app/controllers/bookmark_controller.dart';
import 'package:raynaa_app/app/core/constants/animation_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';

class FavoriteToggle extends StatefulWidget {
  final int itemId;
  final bool isBookmarked;

  FavoriteToggle({required this.itemId, required this.isBookmarked});

  @override
  _FavoriteToggleState createState() => _FavoriteToggleState();
}

class _FavoriteToggleState extends State<FavoriteToggle> {
  late bool isFavorite;
  bool isAnimating = false;
  final double buttonSize = 30.w;

  final BookmarkController bookmarkController = Get.find<BookmarkController>();

  @override
  void initState() {
    super.initState();
    isFavorite = widget.isBookmarked;
  }

  void toggleBookmark() {
    // Fake immediate UI response
    setState(() {
      isFavorite = !isFavorite;
      isAnimating = isFavorite;
    });

    // Call API through BookmarkController
    bookmarkController.toggleBookmark(widget.itemId);

    // Stop animation after 800ms
    Future.delayed(Duration(milliseconds: 800), () {
      if (mounted) {
        setState(() {
          isAnimating = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return GestureDetector(
        onTap: bookmarkController.onLoadingToggleBookmark.value ? null : toggleBookmark,
        child: Container(
          width: buttonSize,
          height: buttonSize,
          alignment: Alignment.center,
          child: _buildChild(),
        ),
      );
    });
  }

  Widget _buildChild() {
    if (bookmarkController.onLoadingToggleBookmark.value && bookmarkController.selectedItemId == widget.itemId) {
      // Show loading indicator if bookmark is being toggled
      return SizedBox(
        width: buttonSize * 0.6,
        height: buttonSize * 0.6,
        child: CircularProgressIndicator(strokeWidth: 2),
      );
    } else if (isAnimating) {
      // Show Lottie animation and SVG icon if animating
      return Stack(
        alignment: Alignment.center,
        children: [
          Lottie.asset(
            AnimationAssetsConstants.pop,
            width: buttonSize,
            height: buttonSize,
            repeat: false,
            fit: BoxFit.contain,
          ),
          SvgPicture.asset(
            isFavorite ? IconsConstatns.heartFilled : IconsConstatns.favorite,
            width: buttonSize,
            height: buttonSize,
            fit: BoxFit.contain,
          ),
        ],
      );
    } else {
      // Show only the SVG icon by default
      return SvgPicture.asset(
        isFavorite ? IconsConstatns.heartFilled : IconsConstatns.favorite,
        width: buttonSize,
        height: buttonSize,
        fit: BoxFit.contain,
      );
    }
  }
}