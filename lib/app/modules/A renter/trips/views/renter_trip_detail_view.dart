import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/buttons/normal_button_component.dart';
import 'package:raynaa_app/app/core/components/buttons/primary_button.dart';
import 'package:raynaa_app/app/core/components/items/trip_state_component.dart';
import 'package:raynaa_app/app/core/components/items/review_component.dart';
import 'package:raynaa_app/app/core/components/others/Typing_text_component.dart';
import 'package:raynaa_app/app/core/components/others/custom_text_field.dart';
import 'package:raynaa_app/app/core/components/others/faded_divider.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/components/others/robot_lottie_compoenet.dart';
import 'package:raynaa_app/app/core/components/others/wait_animation.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/services/url_launching_service.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/models/pagination_model.dart';
import 'package:raynaa_app/app/models/review_model.dart';
import 'package:raynaa_app/app/models/trip_model.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20trips/controller/trip_controller.dart';
import 'package:raynaa_app/app/modules/A%20renter/trips/controllers/review_controller.dart';

class RenterTripDetailView extends StatelessWidget {
  final int tripId;
  final TripController tripController = Get.put(TripController());
  final ReviewController reviewController = Get.put(ReviewController());

  RenterTripDetailView({
    super.key,
    required this.tripId,
  });

  @override
  Widget build(BuildContext context) {
    reviewController.currentPageReview = 1;
    reviewController.selectedStarIndex.value = null;
    reviewController.note.value = null;
    reviewController.reviewTripId.value = tripId;
    reviewController.fetchedReviewList(PaginationModel<ReviewModel>(data: []));
    // tripController.tripId.value = tripId;
    reviewController.fetchReviews();
    print('this is the iiiiiiiiiiiiiiiiiiiiiiiid $tripId');

    tripController.fetchTripDetail(tripId);

    return RefreshIndicator(
      onRefresh: () async {
        reviewController.currentPageReview = 1;

        reviewController.selectedStarIndex.value = null;
        reviewController.note.value = null;
        reviewController.reviewTripId.value = tripId;
        reviewController
            .fetchedReviewList(PaginationModel<ReviewModel>(data: []));
        // tripController.tripId.value = tripId;
        reviewController.fetchReviews();
        tripController.fetchTripDetail(tripId);
      },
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
                        Row(
                          children: [
                            placeHolderText(
                                text: StringAssetsConstants.driverInformation,
                                fontSize: 22.sp,
                                fontFamily:
                                    FontsFamilyAssetsConstants.extraBold)
                          ],
                        ),
                        SizedBox(
                          height: 20.h,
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
                                    if (tripController.currentTripDetail.value!
                                            .driver!.image !=
                                        null) {
                                      return ClipOval(
                                        child: Container(
                                          height: 60.r,
                                          width: 60.r,
                                          child: Image.network(
                                            height: 60.h,
                                            tripController.currentTripDetail
                                                .value!.driver!.image!,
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
                                          tripController.currentTripDetail
                                              .value!.driver!.name,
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
                                      // Row(
                                      //   children: [
                                      //     Text(
                                      //       StringAssetsConstants.driverAccount,
                                      //       style: TextStyle(
                                      //         fontFamily:
                                      //             FontsFamilyAssetsConstants
                                      //                 .bold,
                                      //         color:
                                      //             Colors.black.withOpacity(0.7),
                                      //         fontSize: 16.sp,
                                      //       ),
                                      //     ),

                                      //   ],
                                      // ),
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
                                            isFilled
                                                ? Icons.star
                                                : Icons.star_border,
                                            color: MainColors.primaryColor,
                                            size: 32.sp,
                                          );
                                        }),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              child: Column(
                                children: [
                                  if (tripController.currentTripDetail.value!
                                          .driver!.phone !=
                                      null)
                                    NormalButton(
                                      iconHeight: 20.h,
                                      icon: IconsConstatns.phoneCalling,
                                      width: 118.w,
                                      text: StringAssetsConstants.call,
                                      onPressed: () {
                                        launchPhoneApp(tripController
                                            .currentTripDetail
                                            .value!
                                            .driver!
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
                          height: 12.h,
                        ),
                        Padding(
                          padding: EdgeInsets.all(12.0).r,
                          child: FadedDivider(
                            color: MainColors.dividerGrey,
                            thickness: 1.2,
                            width: 350.w,
                          ),
                        ),
                        TripState != null
                            ? Padding(
                                padding: const EdgeInsets.all(12.0).r,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    AnimationAllDirection(
                                      direction: Direction.right,
                                      delay: 450,
                                      child: TripStateComponent(
                                        state: TripState,
                                        showAnimation: TripState == "pending",
                                        stateActivatable: false,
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
                                    AnimationAllDirection(
                                      direction: Direction.right,
                                      delay: 350,
                                      child: TripStateComponent(
                                        state: TripState,
                                        showAnimation: TripState == "ongoing",
                                        stateActivatable: false,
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
                            : SizedBox(),

                        Row(
                          children: [
                            SizedBox(
                              width: 30.w,
                            ),
                            placeHolderText(
                                text: StringAssetsConstants.theWay,
                                fontSize: 20.sp,
                                fontFamily:
                                    FontsFamilyAssetsConstants.extraBold),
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
                                      width: 10.w,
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
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0).r,
                          child: Container(
                            child: Row(
                              children: [
                                placeHolderText(
                                    text: StringAssetsConstants.tripTime,
                                    fontSize: 22.sp,
                                    fontFamily:
                                        FontsFamilyAssetsConstants.extraBold),
                                SizedBox(
                                  width: 8.w,
                                ),
                                TypingText(
                                    text: tripController
                                        .currentTripDetail.value!.startAtTime!,
                                    style: TextStyle(
                                        fontFamily:
                                            FontsFamilyAssetsConstants.bold))
                              ],
                            ),
                          ),
                        ),

                        SizedBox(
                          height: 50.h,
                        ),

                        ////////////////////////////////
                        Obx(() {
                          print(
                              'Fetched Review Listtttttttttttttttttttttttttttttttttttttttttt: ${reviewController.fetchedReviewList()}');

                          // Printing the data field specifically
                          print(
                              'Fetched Review Dataaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa: ${reviewController.fetchedReviewList()?.data}');
                          if ((reviewController
                                  ?.fetchedReviewList()
                                  ?.data
                                  ?.isNotEmpty ??
                              true)) {
                            return SingleChildScrollView(
                              controller:
                                  reviewController.reviewScrollController,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Obx(() {
                                    // Show shimmer list while loading (only on initial load)
                                    if (reviewController
                                            .onLoadingReview.value &&
                                        reviewController.currentPageReview ==
                                            1) {
                                      return Column(
                                        children: [
                                          SizedBox(
                                            height: 300.h,
                                          ),
                                          Center(
                                            child: WaitAnimation(),
                                          ),
                                        ],
                                      );
                                    }

                                    if ((reviewController
                                                .fetchedReviewList()
                                                ?.data ==
                                            null) &&
                                        !reviewController
                                            .onLoadingReview.value) {
                                      return Column(
                                        children: [
                                          Container(),
                                          // Container(
                                          //   height: 600.h,
                                          //   width: 320.w,
                                          //   child: Center(
                                          //     child: RobotLottieCompoenet(
                                          //       text: StringAssetsConstants
                                          //           .notAvailable,
                                          //       fontsize: 21.sp,
                                          //     ),
                                          //   ),
                                          // ),
                                        ],
                                      );
                                    }

                                    // Display the list of MyTrips once loaded
                                    return Column(
                                      children: [
                                        ListView.builder(
                                          padding: EdgeInsets.zero,
                                          shrinkWrap:
                                              true, // Prevents ListView from taking infinite space
                                          physics:
                                              NeverScrollableScrollPhysics(), // Disable ListView scrolling
                                          itemCount: reviewController
                                              .fetchedReviewList()!
                                              .data!
                                              .length,
                                          itemBuilder: (context, index) {
                                            final reviewData = reviewController
                                                .fetchedReviewList()!
                                                .data![index];
                                            return Padding(
                                              padding:
                                                  EdgeInsets.only(bottom: 10.h),
                                              child: AnimationAllDirection(
                                                delay: index * 20 + 200,
                                                child: ReviewComponent(
                                                  reviewData: reviewData,
                                                ),
                                              ),
                                            );
                                          },
                                        ),

                                        // Show loading spinner at the bottom when fetching more data
                                        if (reviewController
                                                .onLoadingReview.value &&
                                            reviewController.currentPageReview >
                                                1)
                                          Padding(
                                            padding: EdgeInsets.only(top: 16.h),
                                            child:
                                                Center(child: WaitAnimation()),
                                          ),
                                      ],
                                    );
                                  }),
                                ],
                              ),
                            );
                          } else if (tripController
                                  .currentTripDetail.value!.status ==
                              "completed") {
                            return Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    placeHolderText(
                                        text: StringAssetsConstants.rateTheTrip,
                                        fontSize: 26.r,
                                        fontFamily:
                                            FontsFamilyAssetsConstants.bold)
                                  ],
                                ),
                                SizedBox(
                                  height: 10.h,
                                ),
                                Obx(() => Container(
                                      height: 60.h,
                                      width: 250.w,
                                      decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(22.r),
                                        color: MainColors.whiteColor,
                                        boxShadow: [
                                          BoxShadow(
                                            spreadRadius: 2,
                                            color: MainColors.blackColor
                                                .withOpacity(0.2),
                                            blurRadius: 5,
                                          ),
                                        ],
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceEvenly,
                                            children: List.generate(5, (index) {
                                              int selectedIndex =
                                                  reviewController
                                                          .selectedStarIndex
                                                          .value ??
                                                      0;

                                              // if the index is less than selectedIndex, show filled star, else outlined
                                              bool isFilled =
                                                  index < selectedIndex;

                                              return GestureDetector(
                                                onTap: () {
                                                  reviewController
                                                      .updateStarIndex(
                                                          index + 1);
                                                },
                                                child: Icon(
                                                  isFilled
                                                      ? Icons.star
                                                      : Icons.star_border,
                                                  color: isFilled
                                                      ? MainColors.primaryColor
                                                      : MainColors.primaryColor,
                                                  size: 40.w,
                                                ),
                                              );
                                            }),
                                          ),
                                        ],
                                      ),
                                    )),
                                SizedBox(
                                  height: 20.h,
                                ),
                                Padding(
                                  padding:
                                      EdgeInsets.symmetric(horizontal: 8.r),
                                  child: CustomTextField(
                                      onChanged: (value) {
                                        reviewController.note.value = value;
                                      },
                                      labelText: StringAssetsConstants.opinion),
                                ),
                                SizedBox(
                                  height: 20.h,
                                ),
                                Obx(() {
                                  if (reviewController
                                      .onLoadingSubmitReview.value) {
                                    return WaitAnimation();
                                  } else {
                                    return PrimaryButton(
                                        text: StringAssetsConstants.send,
                                        onPressed: () async {
                                          reviewController
                                              .checkReviewSubmit(tripId);
                                        });
                                  }
                                }),
                              ],
                            );
                          } else {
                            return Container();
                          }
                        }),
                        SizedBox(
                          height: 20.h,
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
