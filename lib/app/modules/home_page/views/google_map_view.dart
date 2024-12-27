import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:raynaa_app/app/core/components/buttons/primary_button.dart';
import 'package:raynaa_app/app/core/components/others/snack_bar_custom.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/home_page/controllers/google_map_controller.dart';

class GoogleMapView extends StatelessWidget {
  final GoogleMapViewController controller = Get.put(GoogleMapViewController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Map (Bottom 70%)
          Positioned.fill(
            top: MediaQuery.of(context).size.height * 0.25,
            child: Obx(() {
              return GoogleMap(
                  initialCameraPosition: CameraPosition(
                    target:
                        controller.initialPosition ?? LatLng(36.7372, 3.0866),
                    zoom: 14,
                  ),
                  onMapCreated: (mapController) =>
                      controller.mapController = mapController,
                  onTap: (location) {
                    controller.locationType == 0
                        ? controller.startSelectedLocation.value = location
                        : controller.endSelectedLocation.value = location;
                    controller.fetchAddress(location);
                  },
                  markers: {
                    if (controller.startSelectedLocation.value != null)
                      Marker(
                        markerId: MarkerId('start-location'),
                        position: controller.startSelectedLocation.value!,
                        infoWindow: InfoWindow(
                          title: 'Start Location',
                        ),
                      ),
                    if (controller.endSelectedLocation.value != null)
                      Marker(
                        markerId: MarkerId('end-location'),
                        position: controller.endSelectedLocation.value!,
                        infoWindow: InfoWindow(
                          title: 'End Location',
                        ),
                      ),
                  });
            }),
          ),

          // Top 30% - AppBar and Search Row
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              height: MediaQuery.of(context).size.height * 0.25,
              color: Colors.white,
              child: Column(
                children: [
                  AppBar(
                    centerTitle: true,
                    title: Text("Select Location"),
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
                        // Small Outlined Box
                        Column(
                          children: [
                            // "Start" text
                            Text(
                              'Start',
                              style: TextStyle(
                                fontFamily: FontsFamilyAssetsConstants.bold,
                                fontSize: 14.sp,
                                color: Colors.black,
                              ),
                            ),
                            SizedBox(height: 8.h),

                            // Outlined box
                            Container(
                              width: 15,
                              height: 15,
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey),
                                borderRadius: BorderRadius.circular(5),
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
                        ),

                        SizedBox(width: 10),
                        // Search TextField
                        Expanded(
                          child: Obx(() {
                            if (controller.isFetchingLocation.value ||
                                controller.isLoading.value) {
                              controller.locationController.text =
                                  'جاري البحث...';
                            }
                            return TextField(
                              style: TextStyle(
                                  fontFamily: FontsFamilyAssetsConstants.bold),
                              controller: controller.locationController,
                              decoration: InputDecoration(
                                labelText: 'نقطة البداية',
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
          // Floating Button
          Positioned(
            bottom: 20.h,
            right: 20.w,
            left: 20.w,
            child: PrimaryButton(
              text: 'تاكيد الموقع',
              onPressed: () {
                if (controller.selectedLocation.value != null ||
                    controller.selectedAddress.value.isNotEmpty) {
                  Get.back(result: {
                    'location': controller.selectedLocation.value,
                    'address': controller.selectedAddress.value,
                  });
                } else {
                  SnackBarCustom(
                          title: 'error',
                          message: StringAssetsConstants.pleaseSelectLocation)
                      .show();
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
