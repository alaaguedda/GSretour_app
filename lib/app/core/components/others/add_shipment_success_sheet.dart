import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:raynaa_app/app/core/components/buttons/primary_button.dart';
import 'package:raynaa_app/app/core/constants/animation_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';

class AddShipmentSuccessSheet extends StatelessWidget {
  final VoidCallback onPressedConfirm;
  final VoidCallback onPressedCancel;

  const AddShipmentSuccessSheet({
    required this.onPressedConfirm,
    required this.onPressedCancel,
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

          // ✅ Lottie Animation (non-repeating)
          SizedBox(
            height: 140.h,
            width: 140.w,
            child: Lottie.asset(
              AnimationAssetsConstants.success,
              repeat: false,
            ),
          ),
          SizedBox(height: 20.h),

          // ✅ Success Message
          Text(
            StringAssetsConstants.shipmentCreatedSuccessfully,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: FontsFamilyAssetsConstants.extraBold,
              fontSize: 22.sp,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 30.h),

          // ✅ Confirm Button
          PrimaryButton(
            isAnimation: false,
            text: StringAssetsConstants.goToMyShipments,
            onPressed: onPressedConfirm,
          ),
          SizedBox(height: 18.h),

          // ✅ Cancel Button
          PrimaryButton(
            isAnimation: false,
            textcolor: Colors.black,
            text: StringAssetsConstants.goToHomePage,
            color: Colors.white,
            shadeColor: const Color.fromARGB(255, 215, 215, 215),
            onPressed: onPressedCancel,
          ),
        ],
      ),
    );
  }
}

// ✅ Show bottom sheet function
void showAddShipmentSuccessSheet(
  BuildContext context, {
  required VoidCallback onPressedConfirm,
  required VoidCallback onPressedCancel,
}) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(25.r)),
    ),
    backgroundColor: Colors.transparent,
    builder: (context) {
      return AddShipmentSuccessSheet(
        onPressedConfirm: onPressedConfirm,
        onPressedCancel: onPressedCancel,
      );
    },
  );
}
