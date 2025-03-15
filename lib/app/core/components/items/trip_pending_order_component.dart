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
import 'package:raynaa_app/app/models/order_model.dart';
import 'package:raynaa_app/app/models/shipment_model.dart';

class TripPendingIncomingOrderComponent extends StatelessWidget {
  final OrderController orderController = Get.find<OrderController>();

  final OrderModel orderData;
  final VoidCallback onPressesAccept;
  final VoidCallback onPressedReject;
  TripPendingIncomingOrderComponent({
    Key? key,
    required this.orderData,
    required this.onPressesAccept,
    required this.onPressedReject,
  }) : super(key: key);

  // Method to get state color

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 8.h),
      child: Container(
        width: 390.w,
        height: 490.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(26.0.r),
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
              height: 110.h, // 20% height for the top section
              decoration: BoxDecoration(
                color: Color.fromARGB(255, 232, 232, 232),
                borderRadius:
                    BorderRadius.vertical(top: Radius.circular(16.0.r)),
              ),
              child: Padding(
                padding: EdgeInsets.all(18.0).r,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Left side: State and Icon

                    // Right side: Start and End locations with dots
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Start Location
                        Container(
                          padding: EdgeInsets.only(bottom: 0.0.h),
                          child: Row(
                            children: [
                              Container(
                                width: 8.w,
                                height: 8.w,
                                decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.black),
                              ),
                              SizedBox(width: 8.w),
                              Text(orderData.shipment!.startingWilaya,
                                  style: TextStyle(
                                      color: MainColors.blackColor,
                                      fontSize: 17.sp,
                                      fontFamily:
                                          FontsFamilyAssetsConstants.bold)),
                            ],
                          ),
                        ),
                        // Line
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 2.5.w),
                          child: Container(
                            width: 2.w,
                            height: 20.h,
                            color: Colors.black,
                          ),
                        ),
                        // End Location
                        Container(
                          padding: EdgeInsets.only(top: 0.0.h),
                          child: Row(
                            children: [
                              Container(
                                width: 8.w,
                                height: 8.w,
                                decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.black),
                              ),
                              SizedBox(width: 8.w),
                              Text(orderData.shipment!.arrivalWilaya,
                                  style: TextStyle(
                                      color: MainColors.blackColor,
                                      fontSize: 17.sp,
                                      fontFamily:
                                          FontsFamilyAssetsConstants.bold)),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          orderData.shipment!.shippingDateOnly,
                          style: TextStyle(
                              color: MainColors.blackColor,
                              fontSize: 17.sp,
                              fontWeight: FontWeight.bold,
                              fontFamily: FontsFamilyAssetsConstants.bold),
                        ),
                        placeHolderText(
                            text:
                                orderData.shipment!.waitingDuration.toString(),
                            fontSize: 20.sp,
                            fontFamily: FontsFamilyAssetsConstants.bold)
                      ],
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
                  // black background for the remaining space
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
                            child: Text(orderData.shipment!.truckType,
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
                            child: Text(orderData.shipment!.shippingDateOnly,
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
                            child: Text(
                                orderData.shipment!.waitingDuration.toString(),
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
                      Row(
                        children: [
                          SvgPicture.asset(
                            IconsConstatns.shipmentType,
                            height: 24.h,
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 5.w),
                            child: Text(StringAssetsConstants.shipmentType,
                                style: TextStyle(
                                    fontSize: 17.sp,
                                    fontWeight: FontWeight.bold,
                                    fontFamily:
                                        FontsFamilyAssetsConstants.bold)),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 5.w),
                            child: Text(orderData.shipment!.shipmentType,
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

                      Row(
                        children: [
                          SvgPicture.asset(
                            IconsConstatns.shipmentWeight,
                            height: 24.h,
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 5.w),
                            child: Text(StringAssetsConstants.shipmentWeight,
                                style: TextStyle(
                                    fontSize: 17.sp,
                                    fontWeight: FontWeight.bold,
                                    fontFamily:
                                        FontsFamilyAssetsConstants.bold)),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 5.w),
                            child: Text(orderData.shipment!.weight.toString(),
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
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(StringAssetsConstants.tripPrice,
                              style: TextStyle(
                                  fontSize: 17.sp,
                                  fontWeight: FontWeight.bold,
                                  fontFamily:
                                      FontsFamilyAssetsConstants.extraBold)),
                          Text(orderData.shipment!.price.toString(),
                              style: TextStyle(
                                  color: MainColors.primaryColor,
                                  fontSize: 19.sp,
                                  fontFamily: FontsFamilyAssetsConstants.bold)),
                        ],
                      ),
                      SizedBox(
                        height: 18.h,
                      ),
                      Obx(() {
                        final isSelected =
                            orderController.selectedOrderId.value ==
                                orderData.orderId;
                        final isLoading =
                            orderController.onLoadingUpdateOrder.value;

                        if (isSelected && isLoading) {
                          return WaitAnimation(); // Ensure WaitAnimation is returned
                        } else {
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              NormalButton(
                                iconHeight: 18.h,
                                text: StringAssetsConstants.agree,
                                onPressed: onPressesAccept,
                                color1: const Color.fromARGB(217, 95, 204, 99),
                                color2: const Color.fromARGB(255, 23, 130, 29),
                                shadowColor:
                                    const Color.fromARGB(255, 13, 105, 17),
                              ),
                              NormalButton(
                                text: StringAssetsConstants.decline,
                                onPressed: onPressedReject,
                                color1: const Color.fromARGB(214, 232, 82, 82),
                                color2: const Color.fromARGB(255, 196, 42, 42),
                                shadowColor:
                                    const Color.fromARGB(255, 86, 11, 11),
                              ),
                            ],
                          );
                        }
                      })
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
