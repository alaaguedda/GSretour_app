import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/A%20driver/orders/controllers/shipment_road_controller.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/foundation.dart';

class ShipmentRoadSheet extends StatelessWidget {
  final String startWilaya;
  final String arrivalWilaya;
  final LatLng from;
  final LatLng to;
  final LatLng initialPosition;

  ShipmentRoadSheet({
    required this.startWilaya,
    required this.arrivalWilaya,
    required this.initialPosition,
    required this.from, required this.to, Key? key})
      : super(key: key);

  final shipmentRoadController controller = Get.put(shipmentRoadController());

  @override
  Widget build(BuildContext context) {
    controller.setMarkers(from, to);

    return Container(
      height: 500.h,
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFF1F2233),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(25.r),
          topRight: Radius.circular(25.r),
        ),
      ),
      child: Column(
        children: [
          SizedBox(height: 8.h),
          Container(
            height: 4.h,
            width: 40.w,
            margin: EdgeInsets.symmetric(vertical: 10.h),
            decoration: BoxDecoration(
              color: Colors.grey[400],
              borderRadius: BorderRadius.circular(2.r),
            ),
          ),
          Text(
            StringAssetsConstants.shipmentWay,
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 10.h),
          Obx(() => Stack(
                alignment: Alignment.center,
                children: [
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onPanUpdate: (_) {}, // Prevents sheet drag interference
                    child: Container(
                      width: 400.w,
                      height: 280.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(24.r), // more curve
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(24.r),
                        child: Opacity(
                          opacity: controller.isLoading.value ? 0.5 : 1.0,
                          child: AbsorbPointer(
                            absorbing: false,
                            child: GoogleMap(
                              onMapCreated: controller.setMapController,
                              initialCameraPosition: CameraPosition(
                                target: initialPosition,
                                zoom: 13,
                              ),
                              markers: controller.markers,
                              polylines: controller.polylines,
                              zoomGesturesEnabled: true,
                              scrollGesturesEnabled: true,
                              rotateGesturesEnabled: true,
                              tiltGesturesEnabled: true,
                              myLocationEnabled: false,
                              myLocationButtonEnabled: false,
                              gestureRecognizers: <Factory<
                                  OneSequenceGestureRecognizer>>{
                                Factory<OneSequenceGestureRecognizer>(
                                  () => EagerGestureRecognizer(),
                                ),
                              },
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  if (controller.isLoading.value)
                    Container(
                      width: 400.w,
                      height: 280.h,
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(24.r),
                      ),
                      child: const Center(child: CircularProgressIndicator()),
                    ),
                ],
              )),
          SizedBox(height: 16.h),
          Container(
            width: 380.w,
            height: 100.h,
            padding: EdgeInsets.symmetric(horizontal: 12.w,vertical: 4.h),
            decoration: BoxDecoration(
              color: Color.fromARGB(255, 68, 71, 88),
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.all(8.0).r,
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
                                    color: MainColors.primaryColor),
                              ),
                              SizedBox(width: 8.w),
                              Text(
                                  startWilaya,
                                  style: TextStyle(
                                      color: MainColors.primaryColor,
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
                            color: Colors.white,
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
                                    color: Colors.white),
                              ),
                              SizedBox(width: 8.w),
                              Text(
                                  arrivalWilaya,
                                  style: TextStyle(
                                      color: MainColors.whiteColor,
                                      fontSize: 17.sp,
                                      fontFamily:
                                          FontsFamilyAssetsConstants.bold)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 10.h),
        ],
      ),
    );
  }
}
