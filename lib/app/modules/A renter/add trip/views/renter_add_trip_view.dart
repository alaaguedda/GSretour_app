import 'package:day_night_time_picker/lib/day_night_timepicker_android.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/buttons/primary_button.dart';
import 'package:raynaa_app/app/core/components/items/date_picker_widget.dart';
import 'package:raynaa_app/app/core/components/items/day_night_time_picker.dart';
import 'package:raynaa_app/app/core/components/items/duration_picker.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/home_page/controllers/google_map_controller.dart';
import 'package:raynaa_app/app/modules/home_page/views/google_map_view.dart';

class RenterAddTripView extends StatelessWidget {
  final GoogleMapViewController controller = Get.put(GoogleMapViewController());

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
      body: Padding(
        padding: const EdgeInsets.all(18.0).r,
        child: Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: [
                // Start Location TextField
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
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
                    SizedBox(width: 8.w), // Space between box and TextField
                    Expanded(
                      child: TextField(
                        style: TextStyle(
                          fontFamily: FontsFamilyAssetsConstants.bold,
                        ),
                        controller: controller.startLocationController,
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
                          controller.locationType.value =
                              0; // Set type to start location
                          Get.to(() => GoogleMapView());
                        },
                      ),
                    ),
                  ],
                ),

                // Space between start and end location rows
                SizedBox(height: 0.h),

                // End Location Row
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Column(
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
                    SizedBox(width: 8.w), // Space between circle and TextField
                    Expanded(
                      child: TextField(
                        style: TextStyle(
                          fontFamily: FontsFamilyAssetsConstants.bold,
                        ),
                        controller: controller.endLocationController,
                        readOnly: true,
                        decoration: InputDecoration(
                          labelText:StringAssetsConstants.endLocation,
                          labelStyle: TextStyle(
                            fontFamily: FontsFamilyAssetsConstants.bold,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(18.r),
                          ),
                        ),
                        onTap: () {
                          controller.locationType.value =
                              1; // Set type to end location
                          Get.to(() => GoogleMapView());
                        },
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 50.h,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    placeHolderText(
                        text:StringAssetsConstants.distance,
                        fontSize: 20.sp,
                        fontFamily: FontsFamilyAssetsConstants.bold),
                    placeHolderText(
                        text: '450 km',
                        fontSize: 20.sp,
                        fontFamily: FontsFamilyAssetsConstants.bold),
                  ],
                ),
                SizedBox(
                  height: 20.h,
                ),
                Divider(
                  color: MainColors.blackColor.withOpacity(0.4),
                  endIndent: 50.w,
                  indent: 50.w,
                ),
                SizedBox(
                  height: 30.h,
                ),
                Row(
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
                        DatePickerWidget(),
                        SizedBox(
                          height: 20.h,
                        ),
                        placeHolderText(
                            text: StringAssetsConstants.tripTime,
                            fontSize: 20.sp,
                            fontFamily: FontsFamilyAssetsConstants.bold),
                        CustomTimePicker(
                          onTimeSelected: (time) {
                            debugPrint(
                                'Selected time: ${time.format(context)}');
                          },
                        ),
                      ],
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        placeHolderText(
                            text:StringAssetsConstants.waitTime,
                            fontSize: 20.sp,
                            fontFamily: FontsFamilyAssetsConstants.bold),
                        SizedBox(
                          height: 10.h,
                        ),
                        DurationPickerWidget(),
                        SizedBox(
                          height: 100.h,
                        )
                      ],
                    )
                  ],
                ),
                SizedBox(
                  height: 20.h,
                ),
                Divider(
                  thickness: 1.w,
                  endIndent: 50.w,
                  indent: 50.w,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    placeHolderText(
                        text:StringAssetsConstants.price,
                        fontSize: 25.sp,
                        fontFamily: FontsFamilyAssetsConstants.extraBold),
                    placeHolderText(
                        color: MainColors.primaryColor,
                        text: '2500 دج ',
                        fontSize: 25.sp,
                        fontFamily: FontsFamilyAssetsConstants.extraBold)
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    placeHolderText(
                        text: StringAssetsConstants.tax
                        ,
                        fontSize: 25.sp,
                        fontFamily: FontsFamilyAssetsConstants.extraBold),
                    Padding(
                      padding: EdgeInsets.all(12.0.r),
                      child: placeHolderText(
                          color: MainColors.primaryColor,
                          text: '500 دج ',
                          fontSize: 25.sp,
                          fontFamily: FontsFamilyAssetsConstants.extraBold),
                    )
                  ],
                ),
                SizedBox(
                  height: 90.h,
                ),
                PrimaryButton(text:StringAssetsConstants.next, onPressed: () {}),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
