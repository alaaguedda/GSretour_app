import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/items/renter_my_shipment_component.dart';
import 'package:raynaa_app/app/core/components/items/shipment_no_trip_component.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/components/others/robot_lottie_compoenet.dart';
import 'package:raynaa_app/app/core/components/others/wait_animation.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/models/pagination_model.dart';
import 'package:raynaa_app/app/models/shipment_model.dart';
import 'package:raynaa_app/app/modules/A%20driver/orders/views/trip_detail_view.dart';
import 'package:raynaa_app/app/modules/A%20renter/my%20shipment/views/renter_shipment_pending_order_view.dart';
import 'package:raynaa_app/app/modules/A%20renter/orders/controllers/renter_shipment_controller.dart';
import 'package:raynaa_app/app/modules/A%20renter/trips/views/renter_trip_detail_view.dart';

class RenterMyShipmentView extends StatelessWidget {
  final RenterShipmentController renterShipmentController =
      Get.put(RenterShipmentController());

  RenterMyShipmentView({Key? key}) : super(key: key);

  final RenterOrderToggleController controller =
      Get.put(RenterOrderToggleController());

  @override
  Widget build(BuildContext context) {
    renterShipmentController.currentPageMyShipment = 1;
    renterShipmentController
        .fetchedMyShipmentList(PaginationModel<ShipmentModel>(data: []));
    renterShipmentController.fetchMyShipments();

    renterShipmentController.currentPageMyShipmentNoTrip = 1;
    renterShipmentController
        .fetchedMyShipmentNoTripList(PaginationModel<ShipmentModel>(data: []));
    renterShipmentController.fetchMyShipmentNoTrips();
    return Scaffold(
      backgroundColor: MainColors.whiteColor,
     
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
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
                            text: StringAssetsConstants.Myshipments,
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
          SizedBox(height: 16.h),

          // Toggle Button (Accepted Orders & Orders in Wait)
          Obx(
            () => Container(
              height: 60.h,
              width: 390.w,
              margin: EdgeInsets.symmetric(horizontal: 16.w),
              padding: EdgeInsets.all(4.w),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // Accepted Orders Toggle
                  GestureDetector(
                    onTap: () {
                      renterShipmentController.currentPageMyShipment = 1;
                      renterShipmentController.fetchedMyShipmentList(
                          PaginationModel<ShipmentModel>(data: []));
                      renterShipmentController.fetchMyShipments();
                      controller.isAcceptedSelected.value = true;
                    },
                    child: Container(
                      width: 185.w,
                      height: 50.h,
                      decoration: BoxDecoration(
                        color: controller.isAcceptedSelected.value
                            ? Colors.orange
                            : Colors.grey[200],
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: Center(
                        child: Text(
                          StringAssetsConstants.AcceptedOrders,
                          style: TextStyle(
                            fontFamily: FontsFamilyAssetsConstants.extraBold,
                            fontSize: 18.sp,
                            color: controller.isAcceptedSelected.value
                                ? Colors.white
                                : Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                  // Orders in Wait Toggle
                  GestureDetector(
                    onTap: () {
                      renterShipmentController.currentPageMyShipmentNoTrip = 1;
                      renterShipmentController.fetchedMyShipmentNoTripList(
                          PaginationModel<ShipmentModel>(data: []));
                      renterShipmentController.fetchMyShipmentNoTrips();
                      controller.isAcceptedSelected.value = false;
                    },
                    child: Container(
                      width: 185.w,
                      height: 50.h,
                      decoration: BoxDecoration(
                        color: !controller.isAcceptedSelected.value
                            ? Colors.orange
                            : Colors.grey[200],
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: Center(
                        child: Text(
                          StringAssetsConstants.ordersOnWait,
                          style: TextStyle(
                            fontFamily: FontsFamilyAssetsConstants.extraBold,
                            fontSize: 18.sp,
                            color: !controller.isAcceptedSelected.value
                                ? Colors.white
                                : Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 16.h),

          // List based on selection
          Obx(() {
            if (controller.isAcceptedSelected.value) {
              // Show Accepted Orders (Shipments)
              return _buildShipmentList();
            } else {
              // Show Orders in Wait
              return _buildOrdersInWaitList();
            }
          }),
        ],
      ),
    );
  }

  // Build Shipment List
  Widget _buildShipmentList() {
    return Expanded(
      child: RefreshIndicator(
        color: MainColors.primaryColor,
        backgroundColor: MainColors.whiteColor,
        onRefresh: () async {
          renterShipmentController
              .fetchedMyShipmentList(PaginationModel<ShipmentModel>(data: []));
          renterShipmentController.currentPageMyShipment =
              1; // Reset to the first page if needed

          // Call the fetch function to load new data
          renterShipmentController.fetchMyShipments();
        },
        child: SingleChildScrollView(
          controller: renterShipmentController.myShipmentScrollController,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Obx(() {
                if (renterShipmentController.onLoadingMyShipment.value &&
                    renterShipmentController.currentPageMyShipment == 1) {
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
                        .fetchedMyShipmentList()!
                        .data!
                        .isEmpty &&
                    !renterShipmentController.onLoadingMyShipment.value) {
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
                          .fetchedMyShipmentList()!
                          .data!
                          .length,
                      itemBuilder: (context, index) {
                        final shipmentData = renterShipmentController
                            .fetchedMyShipmentList()!
                            .data![index];
                        return AnimationAllDirection(
                          delay: index * 20 + 200,
                          child: GestureDetector(
                            onTap: () {
                              Get.to(RenterTripDetailView(
                                  tripId: shipmentData.trip!.tripId));
                            },
                            child: RenterShipmentComponent(
                              shipmentData: shipmentData,
                              state: shipmentData.status,
                              onPressedTrip: (){ Get.to(RenterTripDetailView(
                                  tripId: shipmentData.trip!.tripId));},
                            ),
                          ),
                        );
                      },
                    ),

                    // Show loading spinner at the bottom when fetching more data
                    if (renterShipmentController.onLoadingMyShipment.value &&
                        renterShipmentController.currentPageMyShipment > 1)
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
    );
  }

  // Build Orders in Wait List
  Widget _buildOrdersInWaitList() {
    // Replace this with your logic for displaying orders in wait
    return Expanded(
      child: RefreshIndicator(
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
        child: SingleChildScrollView(
          controller: renterShipmentController.myShipmentNoTripScrollController,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Obx(() {
                if (renterShipmentController.onLoadingMyShipmentNoTrip.value &&
                    renterShipmentController.currentPageMyShipmentNoTrip == 1) {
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
                    !renterShipmentController.onLoadingMyShipmentNoTrip.value) {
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
                            onPressedOrders: () {
                              Get.to(RenterShipmentPendingOrderView(
                                  shipmentId: shipmentNoTripData.shipmentId));
                            },
                          ),
                        );
                      },
                    ),

                    // Show loading spinner at the bottom when fetching more data
                    if (renterShipmentController
                            .onLoadingMyShipmentNoTrip.value &&
                        renterShipmentController.currentPageMyShipmentNoTrip >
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
    );
  }
}

// Toggle Controller
class RenterOrderToggleController extends GetxController {
  var isAcceptedSelected = true.obs; // Default selection is "Accepted Orders"
}
