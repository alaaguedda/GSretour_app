import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:raynaa_app/app/core/components/buttons/primary_button.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/floating_animation.dart';

class signInSheetComponent extends StatelessWidget {
  final VoidCallback onPressedConfirm;
  final VoidCallback onPressedCancel;
  final String? title;
  final String? description;

  const signInSheetComponent({
    required this.onPressedConfirm,
    required this.onPressedCancel,
    this.title,
    this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 460.h,
      width: 428.w,
      decoration: BoxDecoration(
        color: const Color(0xFF1F2233),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(25.r),
          topRight: Radius.circular(25.r),
        ),
      ),
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 30.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(height: 12.h),
          FloatingAnimation(
            floatRange: 6,
            child: SvgPicture.asset(
              color: Colors.white,
              IconsConstatns.userActivate,
              height: 90.h,
              width: 90.w,
            ),
          ),
          SizedBox(height: 20.h),
          placeHolderText(
            color: Colors.white,
            text: title ?? StringAssetsConstants.signin,
            fontSize: 32.sp,
            fontFamily: FontsFamilyAssetsConstants.extraBold,
          ),
          SizedBox(height: 8.h),
          Text(
            description ?? StringAssetsConstants.youHaveToSignInToTryThisFeature,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: FontsFamilyAssetsConstants.light,
              color: Colors.white,
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 30.h),

          // Confirm Button
          PrimaryButton(
            isAnimation: false,
            text: StringAssetsConstants.confirm,
            onPressed: onPressedConfirm,
          ),
          SizedBox(height: 18.h),

          // Cancel Button
          PrimaryButton(
            isAnimation: false,
            textcolor: Colors.black,
            text: StringAssetsConstants.cancel,
            color: Colors.white,
            shadeColor: const Color.fromARGB(255, 215, 215, 215),
            onPressed: onPressedCancel,
          ),
        ],
      ),
    );
  }
}


void showsignInBottomSheet(
  BuildContext context, {
  required VoidCallback onPressedConfirm,
  required VoidCallback onPressedCancel,
  String? title,
  String? description,
}) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(25.r)),
    ),
    backgroundColor: Colors.transparent,
    builder: (context) {
      return signInSheetComponent(
        onPressedConfirm: onPressedConfirm,
        onPressedCancel: onPressedCancel,
        title: title,
        description: description,
      );
    },
  );
}
