import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/controllers/order_controller.dart';
import 'package:raynaa_app/app/core/components/items/renter_my_shipment_component.dart';
import 'package:raynaa_app/app/core/components/items/shipment_no_trip_component.dart';
import 'package:raynaa_app/app/core/components/items/shipment_to_link_with_order_component.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/components/others/robot_lottie_compoenet.dart';
import 'package:raynaa_app/app/core/components/others/wait_animation.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/models/pagination_model.dart';
import 'package:raynaa_app/app/models/shipment_model.dart';
import 'package:raynaa_app/app/modules/A%20renter/my%20shipment/views/renter_shipment_pending_order_view.dart';
import 'package:raynaa_app/app/modules/A%20renter/orders/controllers/renter_shipment_controller.dart';

class RenterPendingShipmentView extends StatelessWidget {
  final OrderController orderController = Get.put(OrderController());

  final RenterShipmentController renterShipmentController =
      Get.put(RenterShipmentController());

  RenterPendingShipmentView({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    renterShipmentController.currentPageMyShipmentNoTrip = 1;
    renterShipmentController
        .fetchedMyShipmentNoTripList(PaginationModel<ShipmentModel>(data: []));
    renterShipmentController.fetchMyShipmentNoTrips();
    return Scaffold(
      backgroundColor: MainColors.whiteColor,
      body: RefreshIndicator(
        color: MainColors.primaryColor,
        backgroundColor: MainColors.whiteColor,
        onRefresh: () async {
          renterShipmentController.fetchedMyShipmentNoTripList(
              PaginationModel<ShipmentModel>(data: []));
          renterShipmentController.currentPageMyShipmentNoTrip =
              1; // Reset to the first page if needed

          // Call the fetch function to load new data
          renterShipmentController.fetchMyShipmentNoTrips();
        },
        child: Column(children: [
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
                    width: 280.w,
                    child: Center(
                      child: placeHolderText(
                          text: StringAssetsConstants.shipmentsOnWait,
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
              controller:
                  renterShipmentController.myShipmentNoTripScrollController,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Obx(() {
                    if (renterShipmentController
                            .onLoadingMyShipmentNoTrip.value &&
                        renterShipmentController.currentPageMyShipmentNoTrip ==
                            1) {
                      return Column(
                        children: [
                          SizedBox(height: 300.h),
                          Center(
                            child: WaitAnimation(),
                          ),
                        ],
                      );
                    }

                    // If no shipments are available, display a message
                    if (renterShipmentController
                            .fetchedMyShipmentNoTripList()!
                            .data!
                            .isEmpty &&
                        !renterShipmentController
                            .onLoadingMyShipmentNoTrip.value) {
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

                    // Display the list of shipments once loaded
                    return Column(
                      children: [
                        ListView.builder(
                          padding: EdgeInsets.zero,
                          shrinkWrap:
                              true, // Prevents ListView from taking infinite space
                          physics:
                              NeverScrollableScrollPhysics(), // Disable ListView scrolling
                          itemCount: renterShipmentController
                              .fetchedMyShipmentNoTripList()!
                              .data!
                              .length,
                          itemBuilder: (context, index) {
                            final shipmentNoTripData = renterShipmentController
                                .fetchedMyShipmentNoTripList()!
                                .data![index];
                            return AnimationAllDirection(
                              delay: index * 20 + 200,
                              child: ShipmentNoTripComponent(
                                shipmentData: shipmentNoTripData,
                                state: "noTrip",
                               onPressedOrders:(){ Get.to(RenterShipmentPendingOrderView(shipmentId: shipmentNoTripData.shipmentId));},
                              ),
                            );
                          },
                        ),

                        // Show loading spinner at the bottom when fetching more data
                        if (renterShipmentController
                                .onLoadingMyShipmentNoTrip.value &&
                            renterShipmentController
                                    .currentPageMyShipmentNoTrip >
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
        ]),
      ),
    );
  }
}
