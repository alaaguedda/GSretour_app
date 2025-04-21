import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/buttons/normal_button_component.dart';
import 'package:raynaa_app/app/core/components/items/shipment_state_component.dart';
import 'package:raynaa_app/app/core/components/items/trip_state_component.dart';
import 'package:raynaa_app/app/core/components/others/Typing_text_component.dart';
import 'package:raynaa_app/app/core/components/others/faded_divider.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/components/others/snack_bar_custom.dart';
import 'package:raynaa_app/app/core/components/others/wait_animation.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/services/url_launching_service.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/models/trip_model.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20trips/controller/trip_controller.dart';
import 'package:raynaa_app/app/modules/A%20driver/orders/views/shipment_road_sheet.dart';
import 'package:raynaa_app/app/modules/A%20renter/orders/controllers/renter_shipment_controller.dart';
import 'package:raynaa_app/app/core/components/others/ongoing_trip_sheet.dart';
import 'package:raynaa_app/app/providers/A%20renter/renter_shipment_provider.dart';
import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:http/http.dart' as http;

import 'package:raynaa_app/app/modules/A%20driver/home_page/views/end_marker_widget.dart';
import 'package:raynaa_app/app/modules/A%20driver/home_page/views/start_marker_widget.dart';

class DriverShipmentDetailView extends StatelessWidget {
  final int shipmentId;
  final int tripId;
  final RenterShipmentController shipmentController =
      Get.put(RenterShipmentController());
  final TripController tripController = Get.find<TripController>();

  DriverShipmentDetailView({
    super.key,
    required this.shipmentId,
    required this.tripId,
  });

  @override
  Widget build(BuildContext context) {
    // shipmentController.tripId.value = tripId;
    shipmentController.fetchShipmentDetail(shipmentId);
    return RefreshIndicator(
      onRefresh: () async {},
      child: Scaffold(
        backgroundColor: MainColors.whiteColor,
        body: Obx(() {
          if (shipmentController.onLoadingShipmentDetail.value) {
            return Center(child: WaitAnimation()); // Show loading
          }

          // ✅ Ensure data is available before accessing properties
          if (shipmentController.currentShipmentDetail.value == null) {
            return Center(child: Text("No trip details available"));
          }
          final shipment = shipmentController.currentShipmentDetail.value!;
          final String ShipmentState =
              shipmentController.currentShipmentDetail.value?.status ??
                  "unknown";

          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 14.w),
            child: Column(
              children: [
                SizedBox(
                  height: 40.h,
                ),
                Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 0.w, vertical: 14.h),
                  width: double.infinity,
                  color: MainColors.whiteColor,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Container(
                        child: IconButton(
                            onPressed: () {
                              Get.back();
                            },
                            icon: Icon(Icons.arrow_back_ios)),
                      ),
                      Container(
                        width: 250.w,
                        child: Center(
                          child: placeHolderText(
                              text: StringAssetsConstants.shipmentDetails,
                              fontSize: 32.sp,
                              fontFamily: FontsFamilyAssetsConstants.extraBold),
                        ),
                      ),
                      SizedBox(
                        width: 55.w,
                      )
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          height: 0.h,
                        ),

                        SizedBox(
                          height: 6.sp,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Padding(
                              padding: EdgeInsets.all(10.0),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Obx(() {
                                    if (shipmentController.currentShipmentDetail
                                            .value!.renter!.image !=
                                        null) {
                                      return ClipOval(
                                        child: Container(
                                          height: 60.r,
                                          width: 60.r,
                                          child: Image.network(
                                            height: 60.h,
                                            shipmentController
                                                .currentShipmentDetail
                                                .value!
                                                .renter!
                                                .image!,
                                            fit: BoxFit
                                                .cover, // Ensure the image fits well within the CircleAvatar
                                          ),
                                        ),
                                      );
                                    } else {
                                      return Container(
                                        height: 60.r,
                                        width: 60.r,
                                        child: Image.asset(
                                          height: 60.h,
                                          ImagesConstants.driverFace,
                                          fit: BoxFit
                                              .cover, // Ensure the image fits well within the CircleAvatar
                                        ),
                                      );
                                    }
                                  }),
                                  SizedBox(width: 12.w),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        width: 160.w,
                                        child: Text(
                                          shipmentController
                                              .currentShipmentDetail
                                              .value!
                                              .renter!
                                              .name!,
                                          style: TextStyle(
                                            overflow: TextOverflow.ellipsis,
                                            fontFamily:
                                                FontsFamilyAssetsConstants
                                                    .extraBold,
                                            color: Colors.black,
                                            fontSize: 20.sp,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                      Row(
                                        children: [
                                          Text(
                                            StringAssetsConstants.renterAccount,
                                            style: TextStyle(
                                              fontFamily:
                                                  FontsFamilyAssetsConstants
                                                      .bold,
                                              color:
                                                  Colors.black.withOpacity(0.7),
                                              fontSize: 16.sp,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              child: Column(
                                children: [
                                  if (shipmentController.currentShipmentDetail
                                          .value!.renter!.phone !=
                                      null)
                                    NormalButton(
                                      iconHeight: 20.h,
                                      icon: IconsConstatns.phoneCalling,
                                      width: 118.w,
                                      text: StringAssetsConstants.call,
                                      onPressed: () {
                                        launchPhoneApp(shipmentController
                                            .currentShipmentDetail
                                            .value!
                                            .renter!
                                            .phone);
                                      },
                                      color1: Color.fromARGB(210, 73, 106, 177),
                                      color2: Color.fromARGB(255, 23, 68, 141),
                                      shadowColor:
                                          Color.fromARGB(255, 16, 39, 87),
                                    )
                                  else
                                    Container(),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 16.sp,
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: FadedDivider(
                            color: Colors.grey,
                          ),
                        ),
                        SizedBox(
                          height: 16.sp,
                        ),
                        ShipmentState != null
                            ? Padding(
                                padding: const EdgeInsets.all(12.0).r,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    AnimationAllDirection(
                                      direction: Direction.right,
                                      delay: 450,
                                      child: ShipmentStateComponent(
                                        state: ShipmentState,
                                        showAnimation:
                                            ShipmentState == "pending",
                                        onPressedNextStage: () async {
                                          final result =
                                              await shipmentController
                                                  .updateShipment(
                                                      shipmentId, "shipped");

                                          if (result ==
                                              ShipmentUpdateResult
                                                  .tripNotOngoing) {
                                            showOnGoingTripSheet(
                                              context,
                                              onPressedConfirm: () {
                                                if (shipment.trip?.tripId !=
                                                    null) {
                                                  tripController.updateTrip(
                                                    shipment.trip!.tripId,
                                                    "ongoing",
                                                    onFinish: () {
                                                      Get.back(); // This will run AFTER updateTrip finishes
                                                    },
                                                  );
                                                }
                                              },
                                            );
                                          } else if (result ==
                                              ShipmentUpdateResult.failure) {
                                            SnackBarCustom(
                                              title: StringAssetsConstants
                                                  .inputError,
                                              message:
                                                  "Something went wrong. Please try again.",
                                            ).show();
                                          } else {
                                            // Optionally handle success here too if needed in view
                                            await Future.delayed(const Duration(
                                                milliseconds: 1600));
                                            shipmentController
                                                .fetchTripShipments(tripId);
                                          }
                                        },
                                        stateActivatable:
                                            ShipmentState == "pending",
                                        height: ShipmentState == "pending"
                                            ? 66.h
                                            : 50.h,
                                        width: ShipmentState == "pending"
                                            ? 66.w
                                            : 50.w,
                                        text: StringAssetsConstants.onWaiting,
                                        icon: IconsConstatns.clock,
                                        circleColor: ShipmentState == "pending"
                                            ? MainColors.primaryColor
                                            : MainColors.grey,
                                      ),
                                    ),
                                    Icon(
                                      size: 40.h,
                                      Icons.arrow_forward,
                                      color: MainColors.primaryColor,
                                    ),
                                    AnimationAllDirection(
                                      direction: Direction.right,
                                      delay: 350,
                                      child: ShipmentStateComponent(
                                        state: ShipmentState,
                                        showAnimation:
                                            ShipmentState == "shipped",
                                        onPressedNextStage: () {
                                          shipmentController.updateShipment(
                                              shipmentId, "delivered");
                                          shipmentController
                                              .fetchTripShipments(tripId);
                                        },
                                        stateActivatable:
                                            ShipmentState == "shipped",
                                        height: ShipmentState == "shipped"
                                            ? 66.h
                                            : 50.h,
                                        width: ShipmentState == "shipped"
                                            ? 66.w
                                            : 50.w,
                                        text: StringAssetsConstants.onDoing,
                                        icon: IconsConstatns.onDoing,
                                        circleColor: ShipmentState == "shipped"
                                            ? MainColors.blue
                                            : MainColors.grey,
                                      ),
                                    ),
                                    Icon(
                                      size: 40.h,
                                      Icons.arrow_forward,
                                      color: MainColors.primaryColor,
                                    ),
                                    AnimationAllDirection(
                                      direction: Direction.right,
                                      delay: 300,
                                      child: ShipmentStateComponent(
                                        state: ShipmentState,
                                        showAnimation:
                                            ShipmentState == "delivered",
                                        stateActivatable: false,
                                        height: ShipmentState == "delivered"
                                            ? 66.h
                                            : 50.h,
                                        width: ShipmentState == "delivered"
                                            ? 66.w
                                            : 50.w,
                                        text: StringAssetsConstants.delivered,
                                        icon: IconsConstatns.tickSquar,
                                        circleColor:
                                            ShipmentState == "delivered"
                                                ? MainColors.green
                                                : MainColors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            : SizedBox(), // Return an empty widget if ShipmentState is null

                        SizedBox(
                          height: 10.h,
                        ),
                        SizedBox(
                          height: 10.h,
                        ),

                        Padding(
                          padding: EdgeInsets.all(12.0).r,
                          child: FadedDivider(
                            color: MainColors.dividerGrey,
                            thickness: 1.2,
                            width: 350.w,
                          ),
                        ),
                        Row(
                          children: [
                            SizedBox(
                              width: 30.w,
                            ),
                            placeHolderText(
                                text: StringAssetsConstants.theWay,
                                fontSize: 20.sp,
                                fontFamily:
                                    FontsFamilyAssetsConstants.extraBold)
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Padding(
                              padding: EdgeInsets.all(18.0).r,
                              child: Container(
                                child: Column(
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
                                          Text(
                                              shipmentController
                                                  .currentShipmentDetail
                                                  .value!
                                                  .startingWilaya!,
                                              style: TextStyle(
                                                  color: MainColors.blackColor,
                                                  fontSize: 17.sp,
                                                  fontFamily:
                                                      FontsFamilyAssetsConstants
                                                          .bold)),
                                        ],
                                      ),
                                    ),
                                    // Line
                                    Padding(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 2.5.w),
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
                                          Text(
                                              shipmentController
                                                  .currentShipmentDetail
                                                  .value!
                                                  .arrivalWilaya!,
                                              style: TextStyle(
                                                  color: MainColors.blackColor,
                                                  fontSize: 17.sp,
                                                  fontFamily:
                                                      FontsFamilyAssetsConstants
                                                          .bold)),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            NormalButton(
                              height: 50.h,
                                text: StringAssetsConstants.theWay,
                                onPressed: () {
                                  showModalBottomSheet(
                                    context: context,
                                    isScrollControlled: true,
                                    backgroundColor: Colors.transparent,
                                    builder: (_) => ShipmentRoadSheet(
                                      initialPosition: LatLng(shipmentController
                                          .currentShipmentDetail
                                          .value!
                                          .startingPointLatitude!,shipmentController
                                          .currentShipmentDetail
                                          .value!
                                          .startingPointLongitude!),
                                      startWilaya: shipmentController
                                          .currentShipmentDetail
                                          .value!
                                          .startingWilaya!,
                                      arrivalWilaya: shipmentController
                                          .currentShipmentDetail
                                          .value!
                                          .arrivalWilaya!,
                                      from: LatLng(shipmentController
                                          .currentShipmentDetail
                                          .value!
                                          .startingPointLatitude!,shipmentController
                                          .currentShipmentDetail
                                          .value!
                                          .startingPointLongitude!),
                                      to: LatLng(shipmentController
                                          .currentShipmentDetail
                                          .value!
                                          .arrivalPointLatitude!, shipmentController
                                          .currentShipmentDetail
                                          .value!
                                          .arrivalPointLongitude!),
                                    ),
                                  );
                                }),
                          ],
                        ),
                        Padding(
                          padding: EdgeInsets.all(12.0).r,
                          child: FadedDivider(
                            color: MainColors.dividerGrey,
                            thickness: 1.2,
                            width: 350.w,
                          ),
                        ),
                        Row(
                          children: [
                            SizedBox(
                              width: 12.w,
                            ),
                            placeHolderText(
                                text: StringAssetsConstants.theWantedVehical,
                                fontSize: 20.sp,
                                fontFamily:
                                    FontsFamilyAssetsConstants.extraBold)
                          ],
                        ),
                        Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(12.0).r,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  placeHolderText(
                                      text: StringAssetsConstants.shipmentType,
                                      fontSize: 20.sp,
                                      fontFamily:
                                          FontsFamilyAssetsConstants.extraBold),
                                  placeHolderText(
                                      text: StringAssetsConstants.type,
                                      fontSize: 20.sp,
                                      fontFamily:
                                          FontsFamilyAssetsConstants.extraBold),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                children: [
                                  placeHolderText(
                                      text: shipmentController
                                          .currentShipmentDetail
                                          .value!
                                          .shipmentType!,
                                      fontSize: 20.sp,
                                      fontFamily:
                                          FontsFamilyAssetsConstants.bold),
                                  placeHolderText(
                                      text: shipmentController
                                          .currentShipmentDetail
                                          .value!
                                          .truckType!,
                                      fontSize: 20.sp,
                                      fontFamily:
                                          FontsFamilyAssetsConstants.bold),
                                ],
                              ),
                            ),
                          ],
                        ),
                        Padding(
                          padding: EdgeInsets.all(12.0).r,
                          child: FadedDivider(
                            color: MainColors.dividerGrey,
                            thickness: 1.2,
                            width: 350.w,
                          ),
                        ),
                        Row(
                          children: [
                            SizedBox(
                              width: 12.w,
                            ),
                            placeHolderText(
                                text: StringAssetsConstants.tripDateAndTime,
                                fontSize: 20.sp,
                                fontFamily:
                                    FontsFamilyAssetsConstants.extraBold),
                          ],
                        ),
                        Padding(
                          padding: EdgeInsets.all(8.0).r,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Container(
                                child: Row(
                                  children: [
                                    placeHolderText(
                                        text: StringAssetsConstants.theTime,
                                        fontSize: 22.sp,
                                        fontFamily: FontsFamilyAssetsConstants
                                            .extraBold),
                                    SizedBox(
                                      width: 6.w,
                                    ),
                                    TypingText(
                                        text: shipmentController
                                            .currentShipmentDetail
                                            .value!
                                            .shippingDateOnly!,
                                        style: TextStyle(
                                            fontFamily:
                                                FontsFamilyAssetsConstants
                                                    .bold))
                                  ],
                                ),
                              ),
                              SizedBox(
                                width: 18.w,
                              ),
                              Container(
                                child: Row(
                                  children: [
                                    placeHolderText(
                                        text: StringAssetsConstants.waitTime,
                                        fontSize: 22.sp,
                                        fontFamily: FontsFamilyAssetsConstants
                                            .extraBold),
                                    SizedBox(
                                      width: 6.w,
                                    ),
                                    TypingText(
                                        text: shipmentController
                                            .currentShipmentDetail
                                            .value!
                                            .waitingDuration!
                                            .toString(),
                                        style: TextStyle(
                                            fontFamily:
                                                FontsFamilyAssetsConstants
                                                    .bold))
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
