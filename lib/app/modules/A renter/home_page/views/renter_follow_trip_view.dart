import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/services/firebase_real_time.dart';
import 'package:raynaa_app/app/core/services/location_tracker_service.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/core/styles/floating_animation.dart';

class RenterFolowTripView extends StatelessWidget {
  final FirebaseRealTimeService firebaseRealTimeService =
      FirebaseRealTimeService();
  final LocationTracker locationTracker = Get.put(LocationTracker());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: MainColors.whiteColor,
        title: placeHolderText(
          text: StringAssetsConstants.followTrip,
          fontSize: 30.sp,
          fontFamily: FontsFamilyAssetsConstants.extraBold,
        ),
      ),
      body: Stack(
        children: [
          // Map (Bottom 70%)
          Positioned.fill(
            top: MediaQuery.of(context).size.height * 0.10,
            child: Obx(() {
              final position =
                  locationTracker.position.value; // Get reactive position

              if (position == null) {
                // Show a loading indicator while waiting for position
                return Center(
                  child: CircularProgressIndicator(),
                );
              }

              return GoogleMap(
                initialCameraPosition: CameraPosition(
                  target: LatLng(
                    position.latitude, // Use the position values when available
                    position.longitude,
                  ),
                  zoom: 14,
                ),
                markers: {
                  Marker(
                    markerId: MarkerId('truck-location'),
                    position: LatLng(position.latitude, position.longitude),
                    icon: BitmapDescriptor.defaultMarker,
                    infoWindow: InfoWindow(title: 'Truck Location'),
                  ),
                },
                zoomControlsEnabled: false,
                onMapCreated: (mapController) {
                  // Move the camera to the updated position
                  mapController.animateCamera(
                    CameraUpdate.newLatLng(
                      LatLng(position.latitude, position.longitude),
                    ),
                  );
                },
              );
            }),
          ),

          // Top Gradient Row
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              height: MediaQuery.of(context).size.height * 0.10,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [MainColors.primaryColor, MainColors.shadeColor],
                  begin: Alignment.centerRight,
                  end: Alignment.centerLeft,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Start Location
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 22.w),
                    child: Row(
                      children: [
                        Container(
                          width: 8.w,
                          height: 8.w,
                          decoration: BoxDecoration(
                              shape: BoxShape.circle, color: Colors.white),
                        ),
                        SizedBox(width: 8.w),
                        Text('نيويورك سيتي ',
                            style: TextStyle(
                                color: MainColors.whiteColor,
                                fontSize: 17.sp,
                                fontFamily:
                                    FontsFamilyAssetsConstants.extraBold)),
                      ],
                    ),
                  ),
                  // Line
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 25.5.w),
                    child: Container(
                      width: 2.w,
                      height: 20.h,
                      color: Colors.white,
                    ),
                  ),
                  // End Location
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 22.w),
                    child: Row(
                      children: [
                        Container(
                          width: 8.w,
                          height: 8.w,
                          decoration: BoxDecoration(
                              shape: BoxShape.circle, color: Colors.white),
                        ),
                        SizedBox(width: 8.w),
                        Text('حي الرمال ة الودي',
                            style: TextStyle(
                                color: MainColors.whiteColor,
                                fontSize: 17.sp,
                                fontFamily:
                                    FontsFamilyAssetsConstants.extraBold)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Floating Container (Bottom)
          Positioned(
            bottom: 50.h,
            left: 20.w,
            right: 20.w,
            child: Container(
              height: 110.h,
              width: 350.w,
              padding: EdgeInsets.all(16.r),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10.r,
                  ),
                ],
              ),
              child: Center(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Start Location
                    FloatingAnimation(
                      showShadow: false,
                      floatRange: 7.h,
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 22.w),
                        child: Row(
                          children: [
                            Container(
                              width: 8.w,
                              height: 8.w,
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle, color: Colors.black),
                            ),
                            SizedBox(width: 8.w),
                            Text('نيويورك سيتي ',
                                style: TextStyle(
                                    color: MainColors.blackColor,
                                    fontSize: 17.sp,
                                    fontFamily:
                                        FontsFamilyAssetsConstants.extraBold)),
                          ],
                        ),
                      ),
                    ),
                    // Line
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 25.5.w),
                      child: Container(
                        width: 2.w,
                        height: 20.h,
                        color: Colors.black,
                      ),
                    ),
                    // End Location
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 22.w),
                      child: Row(
                        children: [
                          Container(
                            width: 8.w,
                            height: 8.w,
                            decoration: BoxDecoration(
                                shape: BoxShape.circle, color: Colors.black),
                          ),
                          SizedBox(width: 8.w),
                          Text('حي الرمال ة الودي',
                              style: TextStyle(
                                  color: MainColors.blackColor,
                                  fontSize: 17.sp,
                                  fontFamily:
                                      FontsFamilyAssetsConstants.extraBold)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
