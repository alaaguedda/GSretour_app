import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/buttons/primary_button.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/components/others/wait_animation.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/floating_animation.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20trips/controller/trip_controller.dart';

class OngoingTripSheet extends StatelessWidget {
  final TripController tripController = Get.find<TripController>();
  final VoidCallback onPressedConfirm;

  OngoingTripSheet({
    required this.onPressedConfirm,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 400.h,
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
          SizedBox(
            height: 12.h,
          ),
          FloatingAnimation(
            floatRange: 6,
            child: SvgPicture.asset(
              color: Colors.white,
              IconsConstatns.addTrip, // Random example icon
              height: 90.h,
              width: 90.w,
            ),
          ),
          SizedBox(height: 20.h),
          placeHolderText(
              color: Colors.white,
              text: StringAssetsConstants.changeShipmentState,
              fontSize: 32.sp,
              fontFamily: FontsFamilyAssetsConstants.extraBold),
          SizedBox(
            height: 8.h,
          ),
          Text(
            StringAssetsConstants
                .CanNotChangeShipmentStateBeforeTripDeparturePleaseConfirmTripDeparture,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 30.h),

          // Confirm Button
          Obx(() {
            if (tripController.onLoadingUpdateTrip.value) {
              return WaitAnimation();
            } else {
              return PrimaryButton(
                isAnimation: false,
                text: StringAssetsConstants.Departure,
                onPressed: onPressedConfirm,
              );
            }
          }),
          SizedBox(height: 18.h),

          // Cancel Button
        ],
      ),
    );
  }
}

void showOnGoingTripSheet(
  BuildContext context, {
  required VoidCallback onPressedConfirm,
}) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(25.r)),
    ),
    backgroundColor: Colors.transparent,
    builder: (context) {
      return OngoingTripSheet(
        onPressedConfirm: onPressedConfirm,
      );
    },
  );
}
