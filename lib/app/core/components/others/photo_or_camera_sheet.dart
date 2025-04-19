import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:raynaa_app/app/core/components/buttons/primary_button.dart';
import 'package:raynaa_app/app/core/constants/animation_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';

class PickImageSourceSheet extends StatelessWidget {
  final VoidCallback onPickFromGallery;
  final VoidCallback onTakePhoto;

  const PickImageSourceSheet({
    Key? key,
    required this.onPickFromGallery,
    required this.onTakePhoto,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 300.h,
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
        children: [
          SizedBox(height: 20.h),

          // 🖼 Title
          Text(
           StringAssetsConstants.selectImageSource,
            style: TextStyle(
              fontFamily: FontsFamilyAssetsConstants.extraBold,
              fontSize: 20.sp,
              color: Colors.white,
            ),
          ),

          SizedBox(height: 30.h),

          // 📷 Camera Button
          PrimaryButton(
            isAnimation: false,
            text:StringAssetsConstants.TakeAPhotoWithCamera,
            onPressed: onTakePhoto,
          ),

          SizedBox(height: 18.h),

          // 🖼 Gallery Button
          PrimaryButton(
            isAnimation: false,
            text: StringAssetsConstants.pickFromGallery,
            color: Colors.white,
            textcolor: Colors.black,
            shadeColor: const Color.fromARGB(255, 215, 215, 215),
            onPressed: onPickFromGallery,
          ),
        ],
      ),
    );
  }
}
