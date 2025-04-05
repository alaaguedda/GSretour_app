import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/controllers/order_controller.dart';
import 'package:raynaa_app/app/core/components/buttons/normal_button_component.dart';
import 'package:raynaa_app/app/core/components/others/faded_divider.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/components/others/wait_animation.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/core/styles/floating_animation.dart';
import 'package:raynaa_app/app/models/trip_model.dart';

class TripToLinkWithOrderComponent extends StatelessWidget {
  final OrderController orderController = Get.find<OrderController>();

  final String state;
  final TripModel tripData;
  final VoidCallback onPressedSelect;

  // Constructor with named parameters and default values
  TripToLinkWithOrderComponent({
    Key? key,
    required this.onPressedSelect,
    required this.tripData,
    required this.state, // Default state
  }) : super(key: key);

  // Method to get state color
  Color _getStateColor(String state) {
    switch (state) {
      case "completed":
        return MainColors.green; // Started
      case "pending":
        return MainColors.primaryColor; // Ongoing
      case "canceled":
        return MainColors.red; // Completed
      case "ongoing":
        return MainColors.blue; // Planned
      case "paused":
        return MainColors.grey; // Pending

      default:
        return Colors.grey; // Default state
    }
  }

  // Method to get state icon
  String _getStateIcon(String state) {
    switch (state) {
      case "completed":
        return IconsConstatns.tickSquar; // Started
      case "pending":
        return IconsConstatns.clock; // Ongoing
      case "cancled":
        return IconsConstatns.cancelSign;
      case "ongoing":
        return IconsConstatns.onDoing; // Completed
      case "paused":
        return IconsConstatns.about; // Planned
      // Pending

      default:
        return IconsConstatns.about; // Default icon
    }
  }

  // Method to get state text
  String _getStateText(String state) {
    switch (state) {
      case "completed":
        return StringAssetsConstants.completed; // Started
      case "pending":
        return StringAssetsConstants.onWaiting; // Ongoing
      case "canceled":
        return StringAssetsConstants.cancelled; // Completed
      case "":
        return StringAssetsConstants.accepted; // Planned
      case "ongoing":
        return StringAssetsConstants.onDoing; // Pending

      default:
        return 'غير محدد'; // Undefined
    }
  }

  @override
  Widget build(BuildContext context) {
    // Get color, icon, and text based on state
    final Color stateColor = _getStateColor(state);
    final String stateIcon = _getStateIcon(state);
    final String stateText = _getStateText(state);

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        width: 390.w,
        height: 340.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(32.0.r),
          color: Color.fromARGB(255, 255, 255, 255),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5), // Soft grey shadow
              spreadRadius: 2,
              blurRadius: 7,
              offset: Offset(0, 3), // Shadow position: bottom right
            ),
          ], // Background color for the whole container
        ),
        child: Column(
          children: [
            // Top 20% with state color, locations, and dots
            Container(
              width: double.infinity,
              height: 88.h, // 20% height for the top section
              decoration: BoxDecoration(
                color: stateColor,
                borderRadius:
                    BorderRadius.vertical(top: Radius.circular(32.0.r)),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Left side: State and Icon

                    // Right side: Start and End locations with dots
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Start Location
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 22.0.w),
                          child: Row(
                            children: [
                              Container(
                                width: 8.w,
                                height: 8.w,
                                decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: state == 5
                                        ? Colors.black
                                        : Colors.white),
                              ),
                              SizedBox(width: 8.w),
                              Text(tripData.startingWilaya,
                                  style: TextStyle(
                                      color: state == 5
                                          ? Colors.black
                                          : Colors.white,
                                      fontSize: 17.sp,
                                      fontFamily:
                                          FontsFamilyAssetsConstants.bold)),
                            ],
                          ),
                        ),
                        // Line
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 25.5.w),
                          child: Container(
                            width: 2.w,
                            height: 15.h,
                            color: state == 5 ? Colors.black : Colors.white,
                          ),
                        ),
                        // End Location
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 22.0.w),
                          child: Row(
                            children: [
                              Container(
                                width: 8.w,
                                height: 8.w,
                                decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: state == 5
                                        ? Colors.black
                                        : Colors.white),
                              ),
                              SizedBox(width: 8.w),
                              Text(tripData.arrivalWilaya,
                                  style: TextStyle(
                                      color: state == 5
                                          ? Colors.black
                                          : Colors.white,
                                      fontSize: 17.sp,
                                      fontFamily:
                                          FontsFamilyAssetsConstants.bold)),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            stateText,
                            style: TextStyle(
                                color: state == 5 ? Colors.black : Colors.white,
                                fontSize: 17.sp,
                                fontWeight: FontWeight.bold,
                                fontFamily: FontsFamilyAssetsConstants.bold),
                          ),
                          SizedBox(
                            height: 4.h,
                          ),
                          FloatingAnimation(
                            showShadow: false,
                            floatRange: 5.h,
                            child: SvgPicture.asset(
                              stateIcon,
                              height: 30.sp,
                              color: state == 5 ? Colors.black : Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Bottom 80% with Arabic indicator texts
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(18.0).r,
                child: Container(
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(16.0.r),
                          bottomRight: Radius.circular(16.0.r))),
                  // White background for the remaining space
                  child: Column(
                    children: [
                      // First indicator row
                      Row(
                        children: [
                          Padding(
                            padding: EdgeInsets.all(0.0).r,
                            child: SvgPicture.asset(
                              IconsConstatns.truck,
                              height: 24.h,
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 5.w),
                            child: Text(StringAssetsConstants.vehicalType,
                                style: TextStyle(
                                    fontSize: 17.sp,
                                    fontWeight: FontWeight.bold,
                                    fontFamily:
                                        FontsFamilyAssetsConstants.bold)),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 5.w),
                            child: Text(tripData.TruckTypeName!,
                                style: TextStyle(
                                    fontSize: 17.sp,
                                    fontFamily:
                                        FontsFamilyAssetsConstants.bold)),
                          ),
                        ],
                      ),
                      Padding(
                        padding: EdgeInsets.all(10.0).r,
                        child: FadedDivider(
                          color: MainColors.dividerGrey,
                          thickness: 1.2,
                          width: 350.w,
                        ),
                      ),

                      // Second indicator row
                      Row(
                        children: [
                          SvgPicture.asset(
                            IconsConstatns.calender,
                            height: 24.h,
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 5.w),
                            child: Text(StringAssetsConstants.tripDate,
                                style: TextStyle(
                                    fontSize: 17.sp,
                                    fontWeight: FontWeight.bold,
                                    fontFamily:
                                        FontsFamilyAssetsConstants.bold)),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 5.w),
                            child: Text(tripData.startAtDate,
                                style: TextStyle(
                                    fontSize: 17.sp,
                                    fontFamily:
                                        FontsFamilyAssetsConstants.bold)),
                          ),
                        ],
                      ),
                      Padding(
                        padding: EdgeInsets.all(10.0).r,
                        child: FadedDivider(
                          color: MainColors.dividerGrey,
                          thickness: 1.2,
                          width: 350.w,
                        ),
                      ),
                      // Third indicator row
                      Row(
                        children: [
                          SvgPicture.asset(
                            IconsConstatns.timer,
                            height: 24.h,
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 5.w),
                            child: Text(StringAssetsConstants.waitTime,
                                style: TextStyle(
                                    fontSize: 17.sp,
                                    fontWeight: FontWeight.bold,
                                    fontFamily:
                                        FontsFamilyAssetsConstants.bold)),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 5.w),
                            child: Text(tripData.startAtTime,
                                style: TextStyle(
                                    fontSize: 17.sp,
                                    fontFamily:
                                        FontsFamilyAssetsConstants.bold)),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 20.h,
                      ),
                      Obx(() {
                        final isSelected =
                            orderController.selectedTripId.value ==
                                tripData.tripId;
                        final isLoading =
                            orderController.onLoadingSubmitOrder.value;

                        return Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            if (isSelected && isLoading)
                              WaitAnimation()
                            else if (tripData.status == 'completed')
                              placeHolderText(
                                  text: StringAssetsConstants
                                      .CanNotChooseACompletedTrip,
                                  fontSize: 20.sp,
                                  fontFamily: FontsFamilyAssetsConstants.bold)
                            else if (tripData.isOrdered!)
                              placeHolderText(
                                  text: StringAssetsConstants
                                      .thisOrderAlreadyCreated,
                                  fontSize: 20.sp,
                                  fontFamily: FontsFamilyAssetsConstants.bold)
                            else
                              NormalButton(
                                text: StringAssetsConstants.select,
                                onPressed:
                                    onPressedSelect, // Disable button if selected
                              ),
                          ],
                        );
                      }),

                      // Fifth indicator row
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
