import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:raynaa_app/app/core/components/buttons/normal_button_component.dart';
import 'package:raynaa_app/app/core/components/others/faded_divider.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/models/trip_model.dart';

class SeekHelpComponent extends StatelessWidget {
  final TripModel tripData;
  final VoidCallback onPressedCall;
  SeekHelpComponent({
    Key? key,
    required this.tripData,
    required this.onPressedCall,
  }) : super(key: key);

  // Method to get state color

  @override
  Widget build(BuildContext context) {
    // Get color, icon, and text based on state

    return Padding(
      padding: EdgeInsets.all(16.0).r,
      child: Container(
        width: 386.w,
        height: 380.h,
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
              height: 90.h, // 20% height for the top section
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerRight,
                  end: Alignment.centerLeft,
                  colors: [
                    Color.fromARGB(255, 203, 203, 203), // Starting color
                    Color.fromARGB(255, 239, 239, 239), // Ending color
                  ],
                ),
                borderRadius:
                    BorderRadius.vertical(top: Radius.circular(16.0.r)),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 22.r, vertical: 6.r),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ClipOval(
                        child: Container(
                          child: Container(
                            height: 60.r,
                            width: 60.r,
                            child: tripData.driver!.image != null
                                ? Image.network(
                                    height: 60.h,
                                    tripData.driver!.image!,
                                    fit: BoxFit
                                        .cover, // Ensure the image fits well within the CircleAvatar
                                  )
                                : Icon(
                                    size: 58.h, Icons.person_outline_outlined),
                          ),
                        ),
                      ),
                    ),
                    Container(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              placeHolderText(
                                  text: tripData.driver != null
                                      ? tripData.driver!.name
                                      : StringAssetsConstants.unknown,
                                  fontSize: 20.sp,
                                  fontFamily: FontsFamilyAssetsConstants.bold)
                            ],
                          ),
                          Row(
                            children: [
                              placeHolderText(
                                  text: StringAssetsConstants.driver,
                                  fontSize: 20.sp,
                                  fontFamily: FontsFamilyAssetsConstants.bold),
                            ],
                          )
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
                  // black background for the remaining space
                  child: Column(
                    children: [
                      // First indicator row
                      Padding(
                        padding: const EdgeInsets.all(0.0),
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
                                    Text(tripData.startingWilaya,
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
                                  height: 15.h,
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
                                    Text(tripData.arrivalWilaya,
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
                        padding: EdgeInsets.all(10.0).r,
                        child: FadedDivider(
                          color: MainColors.dividerGrey,
                          thickness: 1.2,
                          width: 350.w,
                        ),
                      ),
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
                            child: Text(tripData!.TruckTypeName!,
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
                          Padding(
                            padding: EdgeInsets.all(0.0).r,
                            child: SvgPicture.asset(
                              IconsConstatns.truck,
                              height: 24.h,
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 5.w),
                            child: Text(StringAssetsConstants.distance,
                                style: TextStyle(
                                    fontSize: 17.sp,
                                    fontWeight: FontWeight.bold,
                                    fontFamily:
                                        FontsFamilyAssetsConstants.bold)),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 5.w),
                            child: Text(
                                '${tripData.driver!.distance!.toString() + StringAssetsConstants.km}',
                                style: TextStyle(
                                    color: MainColors.primaryColor,
                                    fontSize: 17.sp,
                                    fontFamily:
                                        FontsFamilyAssetsConstants.bold)),
                          ),
                        ],
                      ),

                      Padding(
                        padding: EdgeInsets.all(16.0).r,
                        child: FadedDivider(
                          color: MainColors.dividerGrey,
                          thickness: 1.2,
                          width: 350.w,
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          NormalButton(
                            iconHeight: 26.h,
                            icon: IconsConstatns.phoneCalling,
                            width: 200.w,
                            text: StringAssetsConstants.call,
                            onPressed: onPressedCall,
                            color1: Color.fromARGB(210, 73, 106, 177),
                            color2: Color.fromARGB(255, 23, 68, 141),
                            shadowColor: Color.fromARGB(255, 16, 39, 87),
                          ),
                        ],
                      )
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
