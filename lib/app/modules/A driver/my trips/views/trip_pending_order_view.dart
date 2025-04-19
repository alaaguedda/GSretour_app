import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/controllers/order_controller.dart';
import 'package:raynaa_app/app/core/components/items/my_trip_compoenet.dart';
import 'package:raynaa_app/app/core/components/items/trip_pending_order_component.dart';
import 'package:raynaa_app/app/core/components/items/trip_pending_outgoing_order_component.dart';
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

class TripPendingOrderView extends StatelessWidget {
  final int tripId;
  final TripController tripController = Get.find<TripController>();
  final OrderController tripOrderController = Get.put(OrderController());
  final driverTripOrderToggleController toggleController =
      Get.put(driverTripOrderToggleController());

  TripPendingOrderView({Key? key, required this.tripId}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    tripOrderController.currentPageTripPendingIncomingOrder = 1;
    tripOrderController.tripId.value = tripId;
    tripOrderController.fetchedTripPendingIncomingOrderList(
        PaginationModel<OrderModel>(data: []));

    tripOrderController.fetchTripPendingIncomingOrder(tripId);
    return Scaffold(
      backgroundColor: Colors.white,
      body: RefreshIndicator(
        color: MainColors.primaryColor,
        backgroundColor: MainColors.whiteColor,
        onRefresh: () async {
          if (toggleController.isIncomingSelected.value) {
            tripOrderController.fetchedTripPendingIncomingOrderList(
                PaginationModel<OrderModel>(data: []));
            tripOrderController.currentPageTripPendingIncomingOrder = 1;
            tripOrderController.fetchTripPendingIncomingOrder(tripId);
            // Outgoing orders refresh logic
          } else {
            tripOrderController.fetchedTripPendingOutgoingOrderList(
                PaginationModel<OrderModel>(data: []));
            tripOrderController.currentPageTripPendingOutgoingOrder = 1;
            tripOrderController.fetchTripPendingOutgoingOrder(tripId);
          }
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
                      text: StringAssetsConstants.orders,
                      fontSize: 32.sp,
                      fontFamily: FontsFamilyAssetsConstants.extraBold),
                  SizedBox(
                    width: 55.w,
                  )
                ],
              ),
            ),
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
                        tripOrderController
                            .currentPageTripPendingIncomingOrder = 1;
                        tripOrderController.fetchedTripPendingIncomingOrderList(
                            PaginationModel<OrderModel>(data: []));
                        tripOrderController
                            .fetchTripPendingIncomingOrder(tripId);
                        toggleController.isIncomingSelected.value = true;
                      },
                      child: Container(
                        width: 185.w,
                        height: 50.h,
                        decoration: BoxDecoration(
                          color: toggleController.isIncomingSelected.value
                              ? MainColors.primaryColor
                              : Colors.grey[200],
                          borderRadius: BorderRadius.circular(16.r),
                        ),
                        child: Center(
                          child: Text(
                            StringAssetsConstants.rentersOrders,
                            style: TextStyle(
                              fontFamily: FontsFamilyAssetsConstants.extraBold,
                              fontSize: 18.sp,
                              color: toggleController.isIncomingSelected.value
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
                        tripOrderController
                            .currentPageTripPendingOutgoingOrder = 1;
                        tripOrderController.fetchedTripPendingOutgoingOrderList(
                            PaginationModel<OrderModel>(data: []));
                        tripOrderController
                            .fetchTripPendingOutgoingOrder(tripId);
                        toggleController.isIncomingSelected.value = false;
                      },
                      child: Container(
                        width: 185.w,
                        height: 50.h,
                        decoration: BoxDecoration(
                          color: !toggleController.isIncomingSelected.value
                              ? MainColors.primaryColor
                              : Colors.grey[200],
                          borderRadius: BorderRadius.circular(16.r),
                        ),
                        child: Center(
                          child: Text(
                            StringAssetsConstants.myOrders,
                            style: TextStyle(
                              fontFamily: FontsFamilyAssetsConstants.extraBold,
                              fontSize: 18.sp,
                              color: !toggleController.isIncomingSelected.value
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
            Obx(() {
              if (toggleController.isIncomingSelected.value) {
                // Show Accepted Orders (Shipments)
                return _buildPendingIncomingOrders();
              } else {
                // Show Orders in Wait
                return _buildPendingOutgoingOrders();
              }
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildPendingIncomingOrders() {
    return Expanded(
      child: SingleChildScrollView(
        controller:
            tripOrderController.tripPendingIncomingOrderScrollController,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Obx(() {
              // Show shimmer list while loading (only on initial load)
              if (tripOrderController.onLoadingTripPendingIncomingOrder.value &&
                  tripOrderController.currentPageTripPendingIncomingOrder ==
                      1) {
                print('we are fetching the pending incoming orders');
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
              if (tripOrderController
                      .fetchedTripPendingIncomingOrderList()!
                      .data!
                      .isEmpty &&
                  !tripOrderController
                      .onLoadingTripPendingIncomingOrder.value) {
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
                    itemCount: tripOrderController
                        .fetchedTripPendingIncomingOrderList()!
                        .data!
                        .length,
                    itemBuilder: (context, index) {
                      final tripPendingIncomingOrderData = tripOrderController
                          .fetchedTripPendingIncomingOrderList()!
                          .data![index];
                      return Padding(
                        padding: EdgeInsets.only(bottom: 10.h),
                        child: AnimationAllDirection(
                          delay: index * 20 + 200,
                          child: TripPendingIncomingOrderComponent(
                            orderData: tripPendingIncomingOrderData,
                            onPressesAccept: () async {
                              tripOrderController.selectedOrderId.value =
                                  tripPendingIncomingOrderData.orderId;
                              await tripOrderController.updateOrder(
                                  context,
                                  tripPendingIncomingOrderData.orderId,
                                  "accepted");
                              await Future.delayed(
                                  const Duration(milliseconds: 1600), () {
                                tripOrderController
                                    .fetchTripPendingOutgoingOrder(tripId);
                              });
                            },
                            onPressedReject: () async {
                              tripOrderController.selectedOrderId.value =
                                  tripPendingIncomingOrderData.orderId;
                              await tripOrderController.updateOrder(
                                  context,
                                  tripPendingIncomingOrderData.orderId,
                                  "rejected");
                              await Future.delayed(Duration(milliseconds: 1600),
                                  () {
                                tripOrderController
                                    .fetchTripPendingOutgoingOrder(tripId);
                              });
                            },
                          ),
                        ),
                      );
                    },
                  ),

                  // Show loading spinner at the bottom when fetching more data
                  if (tripOrderController
                          .onLoadingTripPendingIncomingOrder.value &&
                      tripOrderController.currentPageTripPendingIncomingOrder >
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
    );
  }

  Widget _buildPendingOutgoingOrders() {
    return Expanded(
      child: SingleChildScrollView(
        controller:
            tripOrderController.tripPendingOutgoingOrderScrollController,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Obx(() {
              // Show shimmer list while loading (only on initial load)
              if (tripOrderController.onLoadingTripPendingOutgoingOrder.value &&
                  tripOrderController.currentPageTripPendingOutgoingOrder ==
                      1) {
                print('we are fetching the pending outgoing orders');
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
              if (tripOrderController
                      .fetchedTripPendingOutgoingOrderList()!
                      .data!
                      .isEmpty &&
                  !tripOrderController
                      .onLoadingTripPendingOutgoingOrder.value) {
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
                    itemCount: tripOrderController
                        .fetchedTripPendingOutgoingOrderList()!
                        .data!
                        .length,
                    itemBuilder: (context, index) {
                      final tripPendingOutgoingOrderData = tripOrderController
                          .fetchedTripPendingOutgoingOrderList()!
                          .data![index];
                      return Padding(
                        padding: EdgeInsets.only(bottom: 10.h),
                        child: AnimationAllDirection(
                          delay: index * 20 + 200,
                          child: TripPendingOutgoingOrderComponent(
                            orderData: tripPendingOutgoingOrderData,
                            onPressedCancel: () async {
                              tripOrderController.selectedOrderId.value =
                                  tripPendingOutgoingOrderData.orderId;

                              bool isDeleted =
                                  await tripOrderController.deleteOrder(
                                context,
                                tripPendingOutgoingOrderData.orderId,
                              );

                              if (isDeleted) {
                                // Only fetch if the delete was successful
                                await tripOrderController
                                    .fetchTripPendingOutgoingOrder(tripId);
                              }
                            },
                          ),
                        ),
                      );
                    },
                  ),

                  // Show loading spinner at the bottom when fetching more data
                  if (tripOrderController
                          .onLoadingTripPendingOutgoingOrder.value &&
                      tripOrderController.currentPageTripPendingOutgoingOrder >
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
    );
  }
}

class driverTripOrderToggleController extends GetxController {
  var isIncomingSelected = true.obs; // Default selection is "Accepted Orders"
}
