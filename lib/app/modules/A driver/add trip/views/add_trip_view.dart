import 'package:day_night_time_picker/lib/day_night_timepicker_android.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/buttons/primary_button.dart';
import 'package:raynaa_app/app/core/components/items/date_picker_widget.dart';
import 'package:raynaa_app/app/core/components/items/day_night_time_picker.dart';
import 'package:raynaa_app/app/core/components/items/duration_picker.dart';
import 'package:raynaa_app/app/core/components/others/faded_divider.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/A%20driver/add%20trip/views/trip_sammury_view.dart';
import 'package:raynaa_app/app/modules/A%20driver/home_page/controllers/google_map_controller.dart';
import 'package:raynaa_app/app/modules/A%20driver/home_page/views/google_map_view.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20trips/controller/trip_controller.dart';

class AddTripView extends StatelessWidget {
  final GoogleMapViewController googleMapViewController =
      Get.put(GoogleMapViewController());
  final TripController tripController = Get.put(TripController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MainColors.whiteColor,
      appBar: AppBar(
        backgroundColor: MainColors.whiteColor,
        title: placeHolderText(
            text: StringAssetsConstants.addTrip,
            fontSize: 30.sp,
            fontFamily: FontsFamilyAssetsConstants.extraBold),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 16.h,
            ),
            // Start Location TextField
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 22).r,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AnimationAllDirection(
                    direction: Get.locale?.languageCode == 'ar'
                        ? Direction.right
                        : Direction.left,
                    child: Column(
                      children: [
                        SizedBox(
                          height: 20.h,
                        ),
                        Container(
                          height: 20.h,
                          width: 20.w,
                          decoration: BoxDecoration(
                            border: Border.all(
                              width: 3.w,
                              color: MainColors.blackColor,
                            ),
                          ),
                        ),
                        SizedBox(height: 4.h), // Space before vertical lines
                        Column(
                          children: List.generate(
                            4, // Number of unconnected lines
                            (index) => Padding(
                              padding: EdgeInsets.symmetric(vertical: 2.h),
                              child: Container(
                                height: 6.h, // Line height
                                width: 2.w, // Line thickness
                                color: Colors.grey,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 8.w), // Space between box and TextField
                  Expanded(
                    child: AnimationAllDirection(
                      direction: Get.locale?.languageCode == 'ar'
                          ? Direction.left
                          : Direction.right,
                      delay: 350,
                      child: TextField(
                        style: TextStyle(
                          fontFamily: FontsFamilyAssetsConstants.bold,
                        ),
                        controller:
                            googleMapViewController.startLocationController,
                        readOnly: true,
                        decoration: InputDecoration(
                          labelText: StringAssetsConstants.startLocation,
                          labelStyle: TextStyle(
                            fontFamily: FontsFamilyAssetsConstants.bold,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(18.r),
                          ),
                        ),
                        onTap: () {
                          googleMapViewController.locationType.value = 0;
                          googleMapViewController.initialPosition =
                              googleMapViewController
                                  .startSelectedLocation.value;
                          // Set type to start location
                          Get.to(() => GoogleMapView());
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Space between start and end location rows
            SizedBox(height: 0.h),

            // End Location Row
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 22).r,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  AnimationAllDirection(
                    direction: Get.locale?.languageCode == 'ar'
                        ? Direction.right
                        : Direction.left,
                    child: Column(
                      children: [
                        Column(
                          children: List.generate(
                            4, // Number of unconnected lines
                            (index) => Padding(
                              padding: EdgeInsets.symmetric(vertical: 2.h),
                              child: Container(
                                height: 6.h, // Line height
                                width: 2.w, // Line thickness
                                color: Colors.grey,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 4.h), // Space before circle
                        Container(
                          height: 20.h,
                          width: 20.w,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.orange,
                          ),
                          child: Center(
                            child: Container(
                              height: 14.h,
                              width: 14.w,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: const Color.fromARGB(255, 255, 255, 255),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 20.h,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 8.w), // Space between circle and TextField
                  Expanded(
                    child: AnimationAllDirection(
                      direction: Get.locale?.languageCode == 'ar'
                          ? Direction.left
                          : Direction.right,
                      delay: 400,
                      child: TextField(
                        style: TextStyle(
                          fontFamily: FontsFamilyAssetsConstants.bold,
                        ),
                        controller:
                            googleMapViewController.endLocationController,
                        readOnly: true,
                        decoration: InputDecoration(
                          labelText: StringAssetsConstants.endLocation,
                          labelStyle: TextStyle(
                            fontFamily: FontsFamilyAssetsConstants.bold,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(18.r),
                          ),
                        ),
                        onTap: () {
                          googleMapViewController.locationType.value = 1;
                          googleMapViewController.initialPosition =
                              googleMapViewController.endSelectedLocation
                                  .value; // Set type to end location
                          Get.to(() => GoogleMapView());
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 50.h,
            ),
            AnimationAllDirection(
              direction: Direction.down,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  placeHolderText(
                      text: StringAssetsConstants.distance,
                      fontSize: 20.sp,
                      fontFamily: FontsFamilyAssetsConstants.bold),
                  placeHolderText(
                      text: '450 km',
                      fontSize: 20.sp,
                      fontFamily: FontsFamilyAssetsConstants.bold),
                ],
              ),
            ),
            SizedBox(
              height: 20.h,
            ),
            AnimationAllDirection(
              delay: 320,
              direction: Direction.down,
              child: FadedDivider(
                width: 380.w,
                thickness: 1.5,
                color: MainColors.dividerGrey,
              ),
            ),
            SizedBox(
              height: 30.h,
            ),
            AnimationAllDirection(
              delay: 350,
              direction: Direction.down,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      placeHolderText(
                          text: StringAssetsConstants.tripDate,
                          fontSize: 20.sp,
                          fontFamily: FontsFamilyAssetsConstants.bold),
                      SizedBox(
                        height: 10.h,
                      ),
                      DatePickerWidget(
                        onDatePicked: (pickedDate) {
                          tripController.selectedDate.value = pickedDate;
                          tripController.updateStartsAt();
                        },
                        initialDateText: StringAssetsConstants.selectDate,
                      ),
                      SizedBox(
                        height: 20.h,
                      ),
                      placeHolderText(
                          text: StringAssetsConstants.tripTime,
                          fontSize: 20.sp,
                          fontFamily: FontsFamilyAssetsConstants.bold),
                      CustomTimePicker(
                        initialText: StringAssetsConstants.selectTime,
                        onTimeSelected: (time) {
                          debugPrint('Selected time: ${time.format(context)}');
                        },
                      ),
                    ],
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      placeHolderText(
                          text: StringAssetsConstants.waitTime,
                          fontSize: 20.sp,
                          fontFamily: FontsFamilyAssetsConstants.bold),
                      SizedBox(
                        height: 10.h,
                      ),
                      DurationPickerWidget(
                        onDurationPicked: (pickedDuration) {
                          tripController.selectedDuration.value =
                              pickedDuration;
                              tripController.updateStartsAt();
                        },
                      ),
                      SizedBox(
                        height: 100.h,
                      )
                    ],
                  )
                ],
              ),
            ),
            SizedBox(
              height: 20.h,
            ),
            AnimationAllDirection(
              direction: Direction.down,
              delay: 400,
              child: FadedDivider(
                width: 380.w,
                thickness: 1.5,
                color: MainColors.dividerGrey,
              ),
            ),
            SizedBox(
              height: 20.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AnimationAllDirection(
                  delay: 500,
                  direction: Get.locale?.languageCode == 'ar'
                      ? Direction.right
                      : Direction.left,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 18.r).r,
                    child: placeHolderText(
                        text: StringAssetsConstants.price,
                        fontSize: 25.sp,
                        fontFamily: FontsFamilyAssetsConstants.extraBold),
                  ),
                ),
                AnimationAllDirection(
                  direction: Get.locale?.languageCode == 'ar'
                      ? Direction.left
                      : Direction.right,
                  delay: 500,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 18.r).r,
                    child: placeHolderText(
                        color: MainColors.primaryColor,
                        text: '2500 دج ',
                        fontSize: 25.sp,
                        fontFamily: FontsFamilyAssetsConstants.extraBold),
                  ),
                )
              ],
            ),
            SizedBox(
              height: 10.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AnimationAllDirection(
                  delay: 530,
                  direction: Get.locale?.languageCode == 'ar'
                      ? Direction.right
                      : Direction.left,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 18.r).r,
                    child: placeHolderText(
                        text: StringAssetsConstants.tax,
                        fontSize: 25.sp,
                        fontFamily: FontsFamilyAssetsConstants.extraBold),
                  ),
                ),
                AnimationAllDirection(
                  direction: Get.locale?.languageCode == 'ar'
                      ? Direction.left
                      : Direction.right,
                  delay: 550,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 18.r),
                    child: placeHolderText(
                        color: MainColors.primaryColor,
                        text: '500 دج ',
                        fontSize: 25.sp,
                        fontFamily: FontsFamilyAssetsConstants.extraBold),
                  ),
                )
              ],
            ),
            SizedBox(
              height: 90.h,
            ),
            PrimaryButton(
                text: StringAssetsConstants.next,
                onPressed: () {
                  // Get.to(TripSammuryView());
                  tripController.submitTrip();
                }),
          ],
        ),
      ),
    );
  }
}
