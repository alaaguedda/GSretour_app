import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/buttons/normal_button_component.dart';
import 'package:raynaa_app/app/core/components/items/trip_state_component.dart';
import 'package:raynaa_app/app/core/components/others/Typing_text_component.dart';
import 'package:raynaa_app/app/core/components/others/faded_divider.dart';
import 'package:raynaa_app/app/core/components/others/ongoing_trip_sheet.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/components/others/shipment_to_deliver_sheet.dart';
import 'package:raynaa_app/app/core/components/others/wait_animation.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/models/trip_model.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20trips/controller/trip_controller.dart';
import 'package:raynaa_app/app/providers/A%20driver/trip_provider.dart';

class TripDetailView extends StatelessWidget {
  final int tripId;
  final TripController tripController = Get.put(TripController());

  TripDetailView({
    super.key,
    required this.tripId,
  });

  @override
  Widget build(BuildContext context) {
    bool isArabic =
        Get.locale?.languageCode == 'ar'; // Check if the language is Arabic

    // tripController.tripId.value = tripId;
    tripController.fetchTripDetail(tripId);
    return RefreshIndicator(
      onRefresh: () async {},
      child: Scaffold(
        backgroundColor: MainColors.whiteColor,
        body: Obx(() {
          if (tripController.onLoadingTripDetail.value) {
            return Center(child: WaitAnimation()); // Show loading
          }

          // ✅ Ensure data is available before accessing properties
          if (tripController.currentTripDetail.value == null) {
            return Center(child: Text("No trip details available"));
          }
          final trip = tripController.currentTripDetail.value!;
          final String TripState =
              tripController.currentTripDetail.value?.status ?? "unknown";

          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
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
                              text: StringAssetsConstants.tripDetails,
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
                      children: [
                        SizedBox(
                          height: 20.h,
                        ),

                        SizedBox(
                          height: 6.sp,
                        ),
                        TripState != null
                            ? Padding(
                                padding: const EdgeInsets.all(0.0).r,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    AnimationAllDirection(
                                      direction: Direction.right,
                                      delay: 450,
                                      child: TripStateComponent(
                                        state: TripState,
                                        showAnimation: TripState == "pending",
                                        onPressedNextStage: () {
                                          tripController.updateTrip(
                                              tripId, "ongoing");
                                          tripController.fetchMyTrips();
                                        },
                                        stateActivatable:
                                            TripState == "pending",
                                        height: TripState == "pending"
                                            ? 66.h
                                            : 50.h,
                                        width: TripState == "pending"
                                            ? 66.w
                                            : 50.w,
                                        text: StringAssetsConstants.onWaiting,
                                        icon: IconsConstatns.clock,
                                        circleColor: TripState == "pending"
                                            ? MainColors.primaryColor
                                            : MainColors.grey,
                                      ),
                                    ),
                                    Icon(
                                      isArabic
                                          ? Icons.arrow_forward
                                          : Icons
                                              .arrow_forward, // Left for Arabic, Right for English
                                      color: MainColors
                                          .primaryColor, // Set the arrow color to orange (or main color)
                                      size: 40
                                          .sp, // Control the size of the arrow icon
                                    ),
                                    AnimationAllDirection(
                                      direction: Direction.right,
                                      delay: 350,
                                      child: TripStateComponent(
                                        state: TripState,
                                        showAnimation: TripState == "ongoing",
                                        onPressedNextStage: () async {
                                          final result = await tripController
                                              .updateTrip(tripId, "completed");
                                          if (result ==
                                              TriptUpdateResult
                                                  .stillShipmentsToDeliver) {
                                            showShipmentToDeliverSheet(
                                                context, trip.tripId);
                                          }
                                          tripController.fetchMyTrips();
                                        },
                                        stateActivatable:
                                            TripState == "ongoing",
                                        height: TripState == "ongoing"
                                            ? 66.h
                                            : 50.h,
                                        width: TripState == "ongoing"
                                            ? 66.w
                                            : 50.w,
                                        text: StringAssetsConstants.onDoing,
                                        icon: IconsConstatns.onDoing,
                                        circleColor: TripState == "ongoing"
                                            ? MainColors.blue
                                            : MainColors.grey,
                                      ),
                                    ),
                                    Icon(
                                      isArabic
                                          ? Icons.arrow_forward
                                          : Icons
                                              .arrow_forward, // Left for Arabic, Right for English
                                      color: MainColors
                                          .primaryColor, // Set the arrow color to orange (or main color)
                                      size: 40
                                          .sp, // Control the size of the arrow icon
                                    ),
                                    AnimationAllDirection(
                                      direction: Direction.right,
                                      delay: 300,
                                      child: TripStateComponent(
                                        state: TripState,
                                        showAnimation: TripState == "completed",
                                        stateActivatable: false,
                                        height: TripState == "completed"
                                            ? 66.h
                                            : 50.h,
                                        width: TripState == "completed"
                                            ? 66.w
                                            : 50.w,
                                        text: StringAssetsConstants.completed,
                                        icon: IconsConstatns.tickSquar,
                                        circleColor: TripState == "completed"
                                            ? MainColors.green
                                            : MainColors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            : SizedBox(), // Return an empty widget if TripState is null

                        SizedBox(
                          height: 10.h,
                        ),
                        // if (TripState == "pending" || TripState == "paused")
                        //   Row(
                        //     mainAxisAlignment: MainAxisAlignment.center,
                        //     children: [
                        //       NormalButton(
                        //         height: 50.h,
                        //         width: 150.w,
                        //         text: StringAssetsConstants.cancelTrip,
                        //         onPressed: () {},
                        //         color1: Color.fromARGB(197, 244, 67, 54),
                        //         color2: const Color.fromARGB(255, 156, 38, 30),
                        //         shadowColor:
                        //             const Color.fromARGB(255, 109, 23, 16),
                        //       ),
                        //     ],
                        //   ),
                        // if (TripState == "ongoing")
                        //   Row(
                        //     mainAxisAlignment: MainAxisAlignment.center,
                        //     children: [
                        //       NormalButton(
                        //         height: 50.h,
                        //         width: 150.w,
                        //         text: StringAssetsConstants.pause,
                        //         onPressed: () {},
                        //         color1: Color.fromARGB(197, 244, 67, 54),
                        //         color2: const Color.fromARGB(255, 156, 38, 30),
                        //         shadowColor:
                        //             const Color.fromARGB(255, 109, 23, 16),
                        //       ),
                        //     ],
                        //   ),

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
                                          tripController.currentTripDetail
                                              .value!.startingWilaya!,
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
                                  padding:
                                      EdgeInsets.symmetric(horizontal: 2.5.w),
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
                                          tripController.currentTripDetail
                                              .value!.arrivalWilaya!,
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
                                      text: StringAssetsConstants.vehicalType,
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
                                      text: tripController.currentTripDetail
                                          .value!.SubcategoryName!,
                                      fontSize: 20.sp,
                                      fontFamily:
                                          FontsFamilyAssetsConstants.bold),
                                  placeHolderText(
                                      text: tripController.currentTripDetail
                                          .value!.TruckTypeName!,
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
                                        text: StringAssetsConstants.tripDate,
                                        fontSize: 22.sp,
                                        fontFamily: FontsFamilyAssetsConstants
                                            .extraBold),
                                    SizedBox(
                                      width: 6.w,
                                    ),
                                    TypingText(
                                        text: tripController.currentTripDetail
                                            .value!.startAtDate!,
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
                                        text: StringAssetsConstants.tripTime,
                                        fontSize: 22.sp,
                                        fontFamily: FontsFamilyAssetsConstants
                                            .extraBold),
                                    SizedBox(
                                      width: 6.w,
                                    ),
                                    TypingText(
                                        text: tripController.currentTripDetail
                                            .value!.startAtTime!,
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
                        Padding(
                          padding: EdgeInsets.all(12.0).r,
                          child: FadedDivider(
                            color: MainColors.dividerGrey,
                            thickness: 1.2,
                            width: 350.w,
                          ),
                        ),
                        // Padding(
                        //   padding: const EdgeInsets.all(8.0),
                        //   child: Row(
                        //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        //     children: [
                        //       Text(StringAssetsConstants.totalPrice,
                        //           style: TextStyle(
                        //               fontSize: 17.sp,
                        //               fontWeight: FontWeight.bold,
                        //               fontFamily: FontsFamilyAssetsConstants.bold)),
                        //       Text('25000دج',
                        //           style: TextStyle(
                        //               fontSize: 17.sp,
                        //               fontFamily: FontsFamilyAssetsConstants.bold)),
                        //     ],
                        //   ),
                        // ),
                        // Padding(
                        //   padding: const EdgeInsets.all(8.0),
                        //   child: Row(
                        //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        //     children: [
                        //       Text(StringAssetsConstants.adminstrationTax,
                        //           style: TextStyle(
                        //               fontSize: 17.sp,
                        //               fontWeight: FontWeight.bold,
                        //               fontFamily: FontsFamilyAssetsConstants.bold)),
                        //       Text('2000دج',
                        //           style: TextStyle(
                        //               fontSize: 17.sp,
                        //               fontFamily: FontsFamilyAssetsConstants.bold)),
                        //     ],
                        //   ),
                        // ),

                        // // Fifth indicator row
                        // Padding(
                        //   padding: const EdgeInsets.all(8.0),
                        //   child: Row(
                        //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        //     children: [
                        //       Text(StringAssetsConstants.yourBalanceInTheTrip,
                        //           style: TextStyle(
                        //               fontSize: 17.sp,
                        //               fontWeight: FontWeight.bold,
                        //               fontFamily:
                        //                   FontsFamilyAssetsConstants.extraBold)),
                        //       Text('27000دج',
                        //           style: TextStyle(
                        //               color: MainColors.primaryColor,
                        //               fontSize: 19.sp,
                        //               fontFamily: FontsFamilyAssetsConstants.bold)),
                        //     ],
                        //   ),
                        // ),

                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              placeHolderText(
                                text: StringAssetsConstants.rateTheDriver,
                                fontSize: 20.sp,
                                fontFamily: FontsFamilyAssetsConstants.bold,
                              ),
                              Row(
                                children: List.generate(5, (index) {
                                  double rating = tripController
                                          .currentTripDetail
                                          .value
                                          ?.driver
                                          ?.rating ??
                                      0;
                                  bool isFilled = rating >= index + 1;
                                  return Icon(
                                    isFilled ? Icons.star : Icons.star_border,
                                    color: MainColors.primaryColor,
                                    size: 32.sp,
                                  );
                                }),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(
                          height: 50.h,
                        )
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
