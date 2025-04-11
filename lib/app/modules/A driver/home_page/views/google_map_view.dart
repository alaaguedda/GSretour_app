import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/modules/A%20driver/home_page/views/end_marker_widget.dart';
import 'package:raynaa_app/app/modules/A%20driver/home_page/views/start_marker_widget.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:raynaa_app/app/core/components/buttons/primary_button.dart';
import 'package:raynaa_app/app/core/components/others/calculate_animation.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/components/others/snack_bar_custom.dart';
import 'package:raynaa_app/app/core/components/others/raynaa_wait_animation.dart';
import 'package:raynaa_app/app/core/components/others/wait_animation.dart';
import 'package:raynaa_app/app/core/components/others/waring_component.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/storage_key_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/services/local_stoage_service.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/A%20driver/home_page/controllers/google_map_view_controller.dart';

class GoogleMapView extends StatelessWidget {
  final GoogleMapViewController controller = Get.put(GoogleMapViewController());

  @override
  Widget build(BuildContext context) {
    controller.setAccountType();

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          // Map (Bottom 70%)
          Positioned.fill(
            top: MediaQuery.of(context).size.height * 0.25,
            child: Stack(
              children: [
                Obx(() => GoogleMap(
                      initialCameraPosition: CameraPosition(
                        target: controller.initialPosition ??
                            LatLng(36.7372, 3.0866),
                        zoom: 11,
                      ),
                      onMapCreated: (mapController) {
                        controller.mapController = mapController;
                      },
                      onCameraMove: (CameraPosition position) {
                        controller.currentCameraPosition.value =
                            position.target;
                      },
                      onCameraIdle: () {
                        final location = controller.currentCameraPosition.value;
                        if (controller.locationType == 0) {
                          controller.startSelectedLocation.value = location;
                        } else {
                          controller.endSelectedLocation.value = location;
                        }
                        controller.fetchAddress(location);
                      },
                      polylines: controller.polylines.toSet(),

                      /// ✨ MARKERS DEFINED HERE
                      markers: {
                        if (controller.locationType.value == 1 &&
                            controller.startSelectedLocation.value != null)
                          Marker(
                            markerId: const MarkerId('start-location'),
                            position: controller.startSelectedLocation.value!,
                            icon: controller.startMarkerIcon.value == null
                                ? BitmapDescriptor.defaultMarker
                                : controller.startMarkerIcon.value!,
                            infoWindow:
                                const InfoWindow(title: 'Start Location'),
                          ),
                        if (controller.locationType.value == 0 &&
                            controller.endSelectedLocation.value != null)
                          Marker(
                            markerId: const MarkerId('end-location'),
                            position: controller.endSelectedLocation.value!,
                            icon: controller.endMarkerIcon.value == null
                                ? BitmapDescriptor.defaultMarker
                                : controller.endMarkerIcon.value!,
                            infoWindow: const InfoWindow(title: 'End Location'),
                          ),
                      },
                    )),

                // Grey marker at end location (shown when selecting start location)

                // Moving center marker (changes color based on locationType)
                Obx(() {
                  if (controller.locationType.value == 0) {
                    return Align(
                      alignment: Alignment.center,
                      child: Container(
                        height: 180,
                        child: Column(
                          children: [
                            StartMarkerWidget(),
                            SizedBox(
                              height: 80,
                            ),
                          ],
                        ),
                      ),
                    );
                  } else {
                    return Align(
                      alignment: Alignment.center,
                      child: Container(
                        height: 180,
                        child: Column(
                          children: [
                            EndMarkerWidget(),
                            SizedBox(
                              height: 80,
                            ),
                          ],
                        ),
                      ),
                    );
                  }
                }),
              ],
            ),
          ),

          // Top 30% - AppBar and Search Row
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              height: MediaQuery.of(context).size.height * 0.25,
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(
                        0.2), // Shadow color (black with some opacity)
                    blurRadius: 8.0, // Blur radius
                    offset:
                        Offset(0, 4), // Horizontal and vertical offset (X, Y)
                  ),
                ],
              ),
              child: Column(
                children: [
                  AppBar(
                    centerTitle: true,
                    title: placeHolderText(
                        text: StringAssetsConstants.addTrip,
                        fontSize: 30.sp,
                        fontFamily: FontsFamilyAssetsConstants.extraBold),
                    backgroundColor: MainColors.whiteColor,
                    elevation: 0,
                  ),
                  Divider(
                    indent: 50.w,
                    endIndent: 50.w,
                    color: Colors.black.withOpacity(0.1),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(15.0).r,
                    child: Row(
                      children: [
                        Obx(() {
                          if (controller.locationType.value == 0) {
                            return Column(
                              children: [
                                // "Start" text
                                Text(
                                  StringAssetsConstants.from,
                                  style: TextStyle(
                                    fontFamily: FontsFamilyAssetsConstants.bold,
                                    fontSize: 14.sp,
                                    color: Colors.black,
                                  ),
                                ),
                                SizedBox(height: 8.h),

                                // Outlined box
                                Container(
                                  width: 17.w,
                                  height: 17.h,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                        color:
                                            const Color.fromARGB(255, 0, 0, 0),
                                        width: 2.w),
                                    borderRadius: BorderRadius.circular(0),
                                  ),
                                ),
                                SizedBox(height: 8.h),

                                // Non-connected vertical line (trace)
                                SizedBox(
                                  height: 10.h,
                                  child: Center(
                                    child: Container(
                                      width: 2,
                                      height: double.infinity,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ),
                              ],
                            );
                          } else {
                            return Column(
                              children: [
                                SizedBox(
                                  height: 10.h,
                                  child: Center(
                                    child: Container(
                                      width: 2,
                                      height: double.infinity,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ),
                                // "Start" text

                                SizedBox(height: 8.h),

                                // Outlined box
                                Container(
                                  width: 17.w,
                                  height: 17.h,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                        color: MainColors.primaryColor,
                                        width: 2.w),
                                    borderRadius: BorderRadius.circular(10).r,
                                  ),
                                ),
                                SizedBox(height: 8.h),
                                Text(
                                  StringAssetsConstants.to,
                                  style: TextStyle(
                                    fontFamily: FontsFamilyAssetsConstants.bold,
                                    fontSize: 14.sp,
                                    color: Colors.black,
                                  ),
                                ),
                                // Non-connected vertical line (trace)
                              ],
                            );
                          }
                        }),

                        SizedBox(width: 10),
                        // Search TextField
                        Expanded(
                          child: Obx(() {
                            if (controller.locationType.value == 0) {
                              // Focusing on the start location
                              if (controller.isFetchingLocation.value ||
                                  controller.isLoadingStartAdress.value) {
                                controller.startLocationController.text =
                                    'جاري البحث...';
                              }
                            } else {
                              // Focusing on the end location
                              if (controller.isFetchingLocation.value ||
                                  controller.isLoadingEndAdress.value) {
                                controller.endLocationController.text =
                                    'جاري البحث...';
                              }
                            }

                            return TextField(
                              style: TextStyle(
                                  fontFamily: FontsFamilyAssetsConstants.bold),
                              controller: controller.locationType.value == 0
                                  ? controller.startLocationController
                                  : controller.endLocationController,
                              decoration: InputDecoration(
                                labelText: controller.locationType.value == 0
                                    ? StringAssetsConstants.startLocation
                                    : StringAssetsConstants.endLocation,
                                labelStyle: TextStyle(
                                    fontFamily:
                                        FontsFamilyAssetsConstants.bold),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(18.r),
                                ),
                              ),
                              onSubmitted: controller.searchLocation,
                            );
                          }),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Obx(() {
          //   // Check if the popup should be visible
          //   if (controller.isPopupVisible.value) {
          //     return Positioned(
          //       top: 240.0.h, // Replace with your responsive height
          //       left: 20,
          //       right: 20,
          //       child: AnimationAllDirection(
          //         direction: Direction.left,
          //         child: WarningPopup(
          //           componentColor: MainColors.primaryColor.withOpacity(0.9),
          //           height: 120.0.h, // Replace with responsive height
          //           width: 390.0.w, // Replace with responsive width
          //           title: StringAssetsConstants.warning,
          //           text: StringAssetsConstants.pleaseSelectLocation,
          //           svgPath: IconsConstatns.warningSign,
          //           onClose: controller.closePopup, // Close action
          //         ),
          //       ),
          //     );
          //   } else {
          //     return Positioned(
          //         child:
          //             Container()); // Return an empty widget if popup is not visible
          //   }
          // }),
          Positioned(
            bottom: 90.h,
            left: 20.w,
            child: GestureDetector(
              onTap: () {
                controller.determinePosition();
              },
              child: Container(
                height: 50.h,
                width: 50.w,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.r),
                    color: MainColors.primaryColor),
                child: Icon(
                  Icons.location_on_outlined,
                  color: MainColors.whiteColor,
                ),
              ),
            ),
          ),
          if (controller.isRenter.value != null && controller.isRenter.value!)
            Obx(() {
              return Positioned(
                  bottom: 90.h,
                  right: 80.w,
                  left: 80.w,
                  child: Container(
                    width: 100.w,
                    height: 100.h,
                    decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                              color: MainColors.blackColor.withOpacity(0.3),
                              blurRadius: 8,
                              spreadRadius: 1,
                              offset: Offset(1, 2)),
                        ],
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20)),
                    child: Padding(
                      padding: EdgeInsets.all(4.0).r,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 2)
                                .r,
                            child: Container(
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  placeHolderText(
                                    text: StringAssetsConstants.distance,
                                    fontSize: 26.sp,
                                    fontFamily: FontsFamilyAssetsConstants.bold,
                                  ),
                                  controller.onFetchingDistance.value
                                      ? CalculateAnimation(
                                          type: StringAssetsConstants.km,
                                        )
                                      : Row(
                                          children: [
                                            placeHolderText(
                                              text: controller.distance.value
                                                  .toString(),
                                              fontSize: 26.sp,
                                              fontFamily:
                                                  FontsFamilyAssetsConstants
                                                      .bold,
                                              color: MainColors.primaryColor,
                                            ),
                                            SizedBox(
                                              width: 4.w,
                                            ),
                                            placeHolderText(
                                              text: StringAssetsConstants.km,
                                              fontSize: 26.sp,
                                              fontFamily:
                                                  FontsFamilyAssetsConstants
                                                      .bold,
                                              color: MainColors.primaryColor,
                                            ),
                                          ],
                                        ),
                                ],
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 2)
                                .r,
                            child: Container(
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  placeHolderText(
                                      text: StringAssetsConstants.price,
                                      fontSize: 26.sp,
                                      fontFamily:
                                          FontsFamilyAssetsConstants.bold),
                                  controller.onFetchingDistance.value
                                      ? CalculateAnimation(
                                          type: StringAssetsConstants.DA,
                                        )
                                      : Row(
                                          children: [
                                            controller.price.value == null
                                                ? placeHolderText(
                                                    text: "//",
                                                    fontSize: 26.sp,
                                                    fontFamily:
                                                        FontsFamilyAssetsConstants
                                                            .bold,
                                                    color:
                                                        MainColors.primaryColor,
                                                  )
                                                : placeHolderText(
                                                    text: controller
                                                        .price.value!
                                                        .toStringAsFixed(2)
                                                        .toString(),
                                                    fontSize: 26.sp,
                                                    fontFamily:
                                                        FontsFamilyAssetsConstants
                                                            .bold,
                                                    color:
                                                        MainColors.primaryColor,
                                                  ),
                                            SizedBox(
                                              width: 4.w,
                                            ),
                                            placeHolderText(
                                              text: StringAssetsConstants.DA,
                                              fontSize: 26.sp,
                                              fontFamily:
                                                  FontsFamilyAssetsConstants
                                                      .bold,
                                              color: MainColors.primaryColor,
                                            ),
                                          ],
                                        )
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ));
            })
          else
            Container(),
          // Floating Button
          Obx(() {
            if (controller.isFetchingLocation.value ||
                controller.onFetchingDistance.value ||
                controller.isLoadingStartAdress.value ||
                controller.isLoadingEndAdress.value) {
              return Positioned(
                  bottom: 20.h,
                  right: 20.w,
                  left: 20.w,
                  child: WaitAnimation());
            } else {
              return Positioned(
                bottom: 20.h,
                right: 20.w,
                left: 20.w,
                child: PrimaryButton(
                  text: controller.locationType.value == 0
                      ? StringAssetsConstants.confirmStartLocation
                      : StringAssetsConstants.confirmEndLocation,
                  onPressed: () {
                    if (controller.locationType.value == 0) {
                      if (controller.selectedAddress.value.isNotEmpty &&
                          controller.startCodePostal.value != null &&
                          !controller.isFetchingLocation.value &&
                          !controller.isLoadingStartAdress.value) {
                        controller.locationType.value = 1;
                        Get.to(
                          () =>
                              GoogleMapView(), // Replace with your destination widget
                        );
                        // Once the GoogleMapView has been navigated, perform the camera animation check
                        if (controller.endSelectedLocation.value != null) {
                          // Animate camera to endSelectedLocation
                          controller.mapController?.animateCamera(
                            CameraUpdate.newLatLng(LatLng(
                              controller.endSelectedLocation.value!.latitude,
                              controller.endSelectedLocation.value!.longitude,
                            )),
                          );
                        } else {
                          // Zoom out the camera a bit
                          controller.mapController?.animateCamera(
                            CameraUpdate.newLatLngZoom(
                              LatLng(
                                  controller
                                      .startSelectedLocation.value!.latitude,
                                  controller
                                      .startSelectedLocation.value!.longitude),
                              11, // You can adjust the zoom level here to zoom out as much as you like
                            ),
                          );
                        }
                      } else if (controller.selectedAddress.value.isEmpty ||
                          controller.startCodePostal.value == null ||
                          controller.isFetchingLocation.value ||
                          controller.isLoadingStartAdress.value) {
                        SnackBarCustom(
                                title: StringAssetsConstants.error,
                                message: StringAssetsConstants
                                    .pleaseSelectStartLocation)
                            .show();
                      } else if (controller.price.value == null &&
                          (controller.isRenter.value ?? false)) {
                        SnackBarCustom(
                                title: StringAssetsConstants.error,
                                message: StringAssetsConstants.priceNotValid)
                            .show();
                      } else {
                        SnackBarCustom(
                                title: StringAssetsConstants.error,
                                message:
                                    StringAssetsConstants.pleaseSelectLocation)
                            .show();
                      }
                    } else if (controller.locationType.value == 1) {
                      // Check if location is selected first (priority condition)
                      if (controller.selectedAddress.value.isNotEmpty &&
                          controller.endCodePostal.value != null &&
                          !controller.isFetchingLocation.value &&
                          !controller.isLoadingEndAdress.value) {
                        Get.back(result: {
                          'location': controller.selectedLocation.value,
                          'address': controller.selectedAddress.value,
                        });
                      }
                      // If the location is not selected, show the "Please select location" message
                      else {
                        SnackBarCustom(
                                title: StringAssetsConstants.error,
                                message: StringAssetsConstants
                                    .pleaseSelectEndLocation)
                            .show();
                      }
                    } else if (controller.price.value == null &&
                        (controller.isRenter.value ?? false)) {
                      // If the price is not valid and it's a renter, show the "Price not valid" message
                      SnackBarCustom(
                              title: StringAssetsConstants.error,
                              message: StringAssetsConstants.priceNotValid)
                          .show();
                    } else {
                      // Default case: show the "Please select location" message if no other conditions are met
                      SnackBarCustom(
                              title: StringAssetsConstants.error,
                              message:
                                  StringAssetsConstants.pleaseSelectLocation)
                          .show();
                    }
                  },
                ),
              );
            }
          }),
        ],
      ),
    );
  }
}
