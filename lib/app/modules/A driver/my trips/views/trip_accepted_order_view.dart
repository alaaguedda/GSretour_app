import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/controllers/order_controller.dart';
import 'package:raynaa_app/app/core/components/items/my_trip_compoenet.dart';
import 'package:raynaa_app/app/core/components/items/trip_shipment_component.dart';
import 'package:raynaa_app/app/core/components/items/trip_pending_order_component.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/components/others/robot_lottie_compoenet.dart';
import 'package:raynaa_app/app/core/components/others/shimmer_component.dart';
import 'package:raynaa_app/app/core/components/others/wait_animation.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/models/order_model.dart';
import 'package:raynaa_app/app/models/pagination_model.dart';
import 'package:raynaa_app/app/models/shipment_model.dart';
import 'package:raynaa_app/app/models/trip_model.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20trips/controller/trip_controller.dart';
import 'package:raynaa_app/app/modules/A%20driver/orders/views/driver_shipment_detail_view.dart';
import 'package:raynaa_app/app/modules/A%20renter/orders/controllers/renter_shipment_controller.dart';

class TripAcceptedOrderView extends StatelessWidget {
  final int tripId;
  final RenterShipmentController tripShipmentsController =
      Get.put(RenterShipmentController());

  TripAcceptedOrderView({Key? key, required this.tripId}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    tripShipmentsController.currentPageTripShipments = 1;
    tripShipmentsController.tripId.value = tripId;
    tripShipmentsController
        .fetchedTripShipmentsList(PaginationModel<ShipmentModel>(data: []));

    tripShipmentsController.fetchTripShipments(tripId);
    return Scaffold(
      backgroundColor: Colors.white,
      body: RefreshIndicator(
        color: MainColors.primaryColor,
        backgroundColor: MainColors.whiteColor,
        onRefresh: () async {
          tripShipmentsController.fetchedTripShipmentsList(
              PaginationModel<ShipmentModel>(data: []));
          tripShipmentsController.currentPageTripShipments =
              1; // Reset to the first page if needed

          // Call the fetch function to load new data
          tripShipmentsController.fetchTripShipments(tripId);
        },
        child: Column(
          children: [
            SizedBox(
              height: 40.h,
            ),
            // Fixed Row acting as an AppBar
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
                  placeHolderText(
                      text: StringAssetsConstants.AcceptedOrders,
                      fontSize: 32.sp,
                      fontFamily: FontsFamilyAssetsConstants.extraBold),
                  SizedBox(
                    width: 55.w,
                  )
                ],
              ),
            ),

            // Main Content
            Expanded(
              child: SingleChildScrollView(
                controller:
                    tripShipmentsController.TripShipmentsScrollController,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Obx(() {
                      // Show shimmer list while loading (only on initial load)
                      if (tripShipmentsController
                              .onLoadingTripShipments.value &&
                          tripShipmentsController.currentPageTripShipments ==
                              1) {
                        print('we are fetching the accepted orders');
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

                      // If no Accepted Orders are available, display a message
                      if (tripShipmentsController
                              .fetchedTripShipmentsList()!
                              .data!
                              .isEmpty &&
                          !tripShipmentsController
                              .onLoadingTripShipments.value) {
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

                      // Display the list of Accepted Orders once loaded
                      return Column(
                        children: [
                          ListView.builder(
                            padding: EdgeInsets.zero,
                            shrinkWrap:
                                true, // Prevents ListView from taking infinite space
                            physics:
                                NeverScrollableScrollPhysics(), // Disable ListView scrolling
                            itemCount: tripShipmentsController
                                .fetchedTripShipmentsList()!
                                .data!
                                .length,
                            itemBuilder: (context, index) {
                              final tripAcceptedShipmentData =
                                  tripShipmentsController
                                      .fetchedTripShipmentsList()!
                                      .data![index];
                              return Padding(
                                padding: EdgeInsets.only(bottom: 10.h),
                                child: AnimationAllDirection(
                                  delay: index * 20 + 200,
                                  child: GestureDetector(
                                    onTap: () {
                                      Get.to(DriverShipmentDetailView(
                                        tripId: tripId,
                                          shipmentId: tripAcceptedShipmentData
                                              .shipmentId));
                                    },
                                    child: TripShipmentComponent(
                                      shipmentData: tripAcceptedShipmentData,
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),

                          // Show loading spinner at the bottom when fetching more data
                          if (tripShipmentsController
                                  .onLoadingTripShipments.value &&
                              tripShipmentsController.currentPageTripShipments >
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
