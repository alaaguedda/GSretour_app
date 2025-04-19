import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/buttons/normal_button_component.dart';
import 'package:raynaa_app/app/core/components/others/faded_divider.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/components/others/wait_animation.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/core/styles/floating_animation.dart';
import 'package:raynaa_app/app/models/order_model.dart';
import 'package:raynaa_app/app/models/shipment_model.dart';
import 'package:raynaa_app/app/modules/A%20renter/orders/controllers/renter_shipment_controller.dart';

class ShipmentToDeliverFromSheetComponent extends StatelessWidget {
  final RenterShipmentController shipmentController =
      Get.put(RenterShipmentController());
  final ShipmentModel shipmentData;
  final VoidCallback onPressedUpdate;

  // Constructor with named parameters and default values
  ShipmentToDeliverFromSheetComponent({
    Key? key,
    required this.shipmentData,
    required this.onPressedUpdate,
  }) : super(key: key);

  // Method to get state color
  Color _getStateColor(String state) {
    switch (state) {
      case "delivered":
        return MainColors.green; // Started
      case "pending":
        return const Color.fromARGB(255, 252, 144, 36); // Ongoing
      case "canceled":
        return MainColors.red; // Completed
      case "shipped":
        return const Color.fromARGB(255, 79, 141, 216); // Planned
      case "":
        return MainColors.grey; // Pending

      default:
        return Colors.grey; // Default state
    }
  }

  // Method to get state icon
  String _getStateIcon(String state) {
    switch (state) {
      case "delivered":
        return IconsConstatns.tickSquar; // Started
      case "pending":
        return IconsConstatns.clock; // Ongoing
      case "cancled":
        return IconsConstatns.cancelSign; // Completed
      case "":
        return IconsConstatns.doubleAccepted; // Planned
      case "shipped":
        return IconsConstatns.onDoing; // Pending

      default:
        return IconsConstatns.Facebook; // Default icon
    }
  }

  // Method to get state text
  String _getStateText(String state) {
    switch (state) {
      case "delivered":
        return StringAssetsConstants.completed; // Started
      case "pending":
        return StringAssetsConstants.onWaiting; // Ongoing
      case "canceled":
        return StringAssetsConstants.cancelled; // Completed
      case "":
        return StringAssetsConstants.accepted; // Planned
      case "shipped":
        return StringAssetsConstants.onDoing; // Pending

      default:
        return 'غير محدد'; // Undefined
    }
  }

  @override
  Widget build(BuildContext context) {
    final renter = shipmentData.renter;
    final image = renter?.image;
    final name = renter?.name ?? StringAssetsConstants.unknown;

    final Color stateColor = _getStateColor(shipmentData.status);
    final String stateIcon = _getStateIcon(shipmentData.status);
    final String stateText = _getStateText(shipmentData.status);

    return Padding(
      padding: EdgeInsets.all(8.0).r,
      child: Container(
        width: 420.w,
        height: 180.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(32.0.r),
          color: const Color(0xFF1F2233),
          boxShadow: [
            // BoxShadow(
            //   color: Colors.grey.withOpacity(0.5),
            //   spreadRadius: 2,
            //   blurRadius: 7,
            //   offset: Offset(0, 3),
            // ),
          ],
        ),
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFF1F2233),
            borderRadius: BorderRadius.circular(32.0.r),
          ),
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // First Row: Image + Name | State + Icon
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Renter info
                  Row(
                    children: [
                      ClipOval(
                        child: Container(
                          height: 50.r,
                          width: 50.r,
                          color: Colors.white,
                          child: image != null
                              ? Image.network(image, fit: BoxFit.cover)
                              : Icon(Icons.person_outline_outlined, size: 45.r),
                        ),
                      ),
                      SizedBox(width: 10.w),
                      placeHolderText(
                        text: name,
                        color: Colors.white,
                        fontSize: 18.sp,
                        fontFamily: FontsFamilyAssetsConstants.bold,
                      ),
                    ],
                  ),
                  // State + Icon
                  Row(
                    children: [
                      Text(
                        stateText,
                        style: TextStyle(
                          color: stateColor,
                          fontSize: 16.sp,
                          fontFamily: FontsFamilyAssetsConstants.bold,
                        ),
                      ),
                      SizedBox(width: 6.w),
                      FloatingAnimation(
                        showShadow: false,
                        floatRange: 5.h,
                        child: SvgPicture.asset(
                          stateIcon,
                          height: 28.sp,
                          color: stateColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 16.h),

              // Second Row: Start/End wilayas | Button
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Start and Arrival Wilayas
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 8.w,
                            height: 8.w,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(width: 8.w),
                          Text(
                            shipmentData.startingWilaya,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 17.sp,
                              fontFamily: FontsFamilyAssetsConstants.bold,
                            ),
                          ),
                        ],
                      ),
                      Container(
                        margin: EdgeInsets.symmetric(
                            vertical: 4.h, horizontal: 2.w),
                        width: 2.w,
                        height: 15.h,
                        color: Colors.white,
                      ),
                      Row(
                        children: [
                          Container(
                            width: 8.w,
                            height: 8.w,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(width: 8.w),
                          Text(
                            shipmentData.arrivalWilaya,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 17.sp,
                              fontFamily: FontsFamilyAssetsConstants.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  // Button or Check icon
                  if (shipmentData.status == "delivered")
                    Icon(
                      Icons.check_circle,
                      size: 40.h,
                      color: MainColors.green,
                    )
                  else
                    Obx(() {
                      if (shipmentController.onLoadingUpdateShipmentFromSheet.value &&
                          shipmentController.shipmentToUpdateId.value ==
                              shipmentData.shipmentId) {
                        return WaitAnimation(
                          color: stateColor,
                        );
                      } else {
                        return NormalButton(
                          height: 45.h,
                          width: 120.w,
                          text: shipmentData.status == "shipped"
                              ? StringAssetsConstants.delivered
                              : shipmentData.status == "pending"
                                  ? StringAssetsConstants.nextStage
                                  : StringAssetsConstants.unknown,
                          color1: stateColor,
                          color2: stateColor,
                          shadowColor: stateColor.withOpacity(0.6),
                          onPressed: onPressedUpdate,
                        );
                      }
                    }),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
