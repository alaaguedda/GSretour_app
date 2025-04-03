import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/others/wait_animation.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/core/styles/floating_animation.dart';
import 'package:raynaa_app/app/modules/A%20renter/orders/controllers/renter_shipment_controller.dart';

class ShipmentStateComponent extends StatelessWidget {
    final RenterShipmentController shipmentController = Get.find<RenterShipmentController>();

  final String state;
  final String text;
  final String icon;
  final Color circleColor;
  final double height;
  final double width;
  final bool stateActivatable;
  final bool? showAnimation;
  final VoidCallback? onPressedNextStage;

   ShipmentStateComponent({
    Key? key,
    required this.state,
    required this.text,
    required this.icon,
    required this.circleColor,
    required this.height,
    required this.width,
    required this.stateActivatable,
    this.showAnimation = true,
    this.onPressedNextStage,
  }) : super(key: key);

  Color _getStateColor(String state) {
    switch (state) {
      case "delivered":
        return MainColors.green; // Started
      case "pending":
        return MainColors.primaryColor; // Ongoing
      case "canceled":
        return MainColors.red; // Completed
      case "shipped":
        return MainColors.blue; // Planned
      case "paused":
        return MainColors.grey; // Pending

      default:
        return Colors.grey; // Default state
    }
  }

  @override
  Widget build(BuildContext context) {
    final Color stateColor = _getStateColor(state);
    Widget iconContainer = Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: circleColor,
        shape: BoxShape.circle,
      ),
      child: Center(
        child: SvgPicture.asset(
          icon,
          width: width * 0.6,
          height: height * 0.6,
          color: Colors.white,
          fit: BoxFit.contain,
        ),
      ),
    );

    return Padding(
      padding: EdgeInsets.all(0).r,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 120.w,
            child: Center(
              child: Text(
                text,
                style: TextStyle(
                  fontFamily: FontsFamilyAssetsConstants.bold,
                  fontSize: 16.0.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          SizedBox(height: 28.0.h),
          showAnimation!
              ? FloatingAnimation(showShadow: false, child: iconContainer)
              : iconContainer,
          SizedBox(height: 32.0.h),
          stateActivatable
              ? Obx(() {
                  if (shipmentController.onLoadingUpdateShipment.value) {
                    return Container(
                        height: 40.h,
                        child: WaitAnimation(
                          color: stateColor,
                        ));
                  } else {
                    return GestureDetector(
                      onTap: onPressedNextStage,
                      child: Container(
                        width: 120.w,
                        height: 40.h,
                        padding: EdgeInsets.symmetric(
                            vertical: 6.0.h, horizontal: 16.0.w),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20.0.r),
                          gradient: LinearGradient(
                            colors: [stateColor, stateColor.withOpacity(0.8)],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            StringAssetsConstants.nextStage,
                            style: TextStyle(
                              fontFamily: FontsFamilyAssetsConstants.bold,
                              fontSize: 14.0.sp,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    );
                  }
                })
              : SizedBox(),
        ],
      ),
    );
  }
}
