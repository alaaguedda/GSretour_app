import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/items/my_trip_compoenet.dart';
import 'package:raynaa_app/app/core/components/items/renter_my_shipment_component.dart';
import 'package:raynaa_app/app/core/components/items/renter_shipment_to_follow_component.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/components/others/robot_lottie_compoenet.dart';
import 'package:raynaa_app/app/core/components/others/shimmer_component.dart';
import 'package:raynaa_app/app/core/components/others/wait_animation.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/services/location_tracker_service.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/models/pagination_model.dart';
import 'package:raynaa_app/app/models/shipment_model.dart';
import 'package:raynaa_app/app/models/trip_model.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20trips/controller/trip_controller.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20trips/views/trip_accepted_order_view.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20trips/views/trip_pending_order_view.dart';
import 'package:raynaa_app/app/modules/A%20driver/orders/views/trip_detail_view.dart';
import 'package:raynaa_app/app/modules/A%20renter/home_page/views/renter_follow_trip_view.dart';
import 'package:raynaa_app/app/modules/A%20renter/orders/controllers/renter_shipment_controller.dart';

class RenterShipmentsToFollow extends StatelessWidget {
  final LocationTracker locationTracker = Get.put(LocationTracker());
  final RenterShipmentController shipmentController =
      Get.put(RenterShipmentController());

  RenterShipmentsToFollow({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    shipmentController
        .fetchedShippedShipmentsList(PaginationModel<ShipmentModel>(data: []));
    shipmentController.currentPageShippedShipments = 1;
    shipmentController.fetchShippedShipments();
    return Scaffold(
      backgroundColor: Colors.white,
      body: RefreshIndicator(
        color: MainColors.primaryColor,
        backgroundColor: MainColors.whiteColor,
        onRefresh: () async {
          shipmentController.fetchedShippedShipmentsList(
              PaginationModel<ShipmentModel>(data: []));
          shipmentController.currentPageShippedShipments = 1;
          shipmentController.fetchShippedShipments();
        },
        child: Column(
          children: [
            // Fixed Row acting as an AppBar
            SizedBox(
              height: 40.h,
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 0.w, vertical: 14.h),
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
                          text: StringAssetsConstants.myTrips,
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

            // Main Content
            Expanded(
              child: SingleChildScrollView(
                controller: shipmentController.shippedShipmentsScrollController,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Obx(() {
                      // Show shimmer list while loading (only on initial load)
                      if (shipmentController.onLoadingShippedShipments.value &&
                          shipmentController.currentPageShippedShipments == 1) {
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

                      // If no MyTrips are available, display a message
                      if (shipmentController
                              .fetchedShippedShipmentsList()!
                              .data!
                              .isEmpty &&
                          !shipmentController.onLoadingShippedShipments.value) {
                        return Column(
                          children: [
                            SizedBox(height: 200.h),
                            Container(
                              height: 600.h,
                              width: 320.w,
                              child: Center(
                                child: RobotLottieCompoenet(
                                  text: StringAssetsConstants.notAvailable,
                                  fontsize: 21.sp,
                                ),
                              ),
                            ),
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
                            itemCount: shipmentController
                                .fetchedShippedShipmentsList()!
                                .data!
                                .length,
                            itemBuilder: (context, index) {
                              final shipmentdata = shipmentController
                                  .fetchedShippedShipmentsList()!
                                  .data![index];
                              return Padding(
                                padding: EdgeInsets.only(bottom: 10.h),
                                child: AnimationAllDirection(
                                  delay: index * 20 + 200,
                                  child: RenterShipmentToFollowComponent(
                                    shipmentData: shipmentdata,
                                    state: shipmentdata.status,
                                    onPressedFollow: () {
                                      locationTracker.fetchDriverLocation(shipmentdata.trip!.driverId!);
                                      Get.to(RenterFolowTripView(
                                          driverId:
                                              shipmentdata.trip!.driverId!));
                                    },
                                  ),
                                ),
                              );
                            },
                          ),

                          // Show loading spinner at the bottom when fetching more data
                          if (shipmentController
                                  .onLoadingShippedShipments.value &&
                              shipmentController.currentPageShippedShipments >
                                  1)
                            Padding(
                              padding: EdgeInsets.only(top: 16.h),
                              child: Center(child: WaitAnimation()),
                            ),
                        ],
                      );
                    }),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
