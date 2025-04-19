import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/controllers/order_controller.dart';
import 'package:raynaa_app/app/core/components/items/renter_my_shipment_component.dart';
import 'package:raynaa_app/app/core/components/items/shipment_no_trip_component.dart';
import 'package:raynaa_app/app/core/components/items/shipment_pending_incoming_order_component.dart';
import 'package:raynaa_app/app/core/components/items/shipment_pending_outgoing_order_component.dart';
import 'package:raynaa_app/app/core/components/items/shipment_to_link_with_order_component.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/components/others/robot_lottie_compoenet.dart';
import 'package:raynaa_app/app/core/components/others/wait_animation.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/models/order_model.dart';
import 'package:raynaa_app/app/models/pagination_model.dart';
import 'package:raynaa_app/app/models/shipment_model.dart';
import 'package:raynaa_app/app/modules/A%20renter/orders/controllers/renter_shipment_controller.dart';

class RenterShipmentPendingOrderView extends StatelessWidget {
  final OrderController orderController = Get.put(OrderController());
  final int shipmentId;
  final renterShipmentOrderToggleController toggleController =
      Get.put(renterShipmentOrderToggleController());

  RenterShipmentPendingOrderView({Key? key, required this.shipmentId})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    orderController.currentPageShipmentPendingIncomingOrder = 1;
    orderController.fetchedShipmentPendingIncomingOrderList(
        PaginationModel<OrderModel>(data: []));
    orderController.fetchShipmentPendingIncomingOrder(shipmentId);
    orderController.currentPageShipmentPendingOutgoingOrder = 1;
    orderController.fetchedShipmentPendingOutgoingOrderList(
        PaginationModel<OrderModel>(data: []));
    orderController.fetchShipmentPendingOutgoingOrder(shipmentId);
    return Scaffold(
      backgroundColor: MainColors.whiteColor,
      body: RefreshIndicator(
        color: MainColors.primaryColor,
        backgroundColor: MainColors.whiteColor,
        onRefresh: () async {
          if (toggleController.isIncomingSelected.value) {
            orderController.currentPageShipmentPendingIncomingOrder = 1;
            orderController.fetchedShipmentPendingIncomingOrderList(
                PaginationModel<OrderModel>(data: []));
            orderController.fetchShipmentPendingIncomingOrder(shipmentId);
          } else {
            orderController.currentPageShipmentPendingOutgoingOrder = 1;
            orderController.fetchedShipmentPendingOutgoingOrderList(
                PaginationModel<OrderModel>(data: []));
            orderController.fetchShipmentPendingOutgoingOrder(shipmentId);
          }
        },
        child: Column(children: [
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
                      orderController.currentPageShipmentPendingIncomingOrder =
                          1;
                      orderController.fetchedShipmentPendingIncomingOrderList(
                          PaginationModel<OrderModel>(data: []));
                      orderController
                          .fetchShipmentPendingIncomingOrder(shipmentId);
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
                          StringAssetsConstants.driversOrders,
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
                      orderController.currentPageShipmentPendingOutgoingOrder =
                          1;
                      orderController.fetchedShipmentPendingOutgoingOrderList(
                          PaginationModel<OrderModel>(data: []));
                      orderController
                          .fetchShipmentPendingOutgoingOrder(shipmentId);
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
        ]),
      ),
    );
  }

  Widget _buildPendingIncomingOrders() {
    return Expanded(
      child: SingleChildScrollView(
        controller:
            orderController.shipmentPendingIncomingOrderScrollController,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Obx(() {
              if (orderController.onLoadingShipmentPendingIncomingOrder.value &&
                  orderController.currentPageShipmentPendingIncomingOrder ==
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
              if (orderController
                      .fetchedShipmentPendingIncomingOrderList()!
                      .data!
                      .isEmpty &&
                  !orderController
                      .onLoadingShipmentPendingIncomingOrder.value) {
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
                    itemCount: orderController
                        .fetchedShipmentPendingIncomingOrderList()!
                        .data!
                        .length,
                    itemBuilder: (context, index) {
                      final shipmentOrderData = orderController
                          .fetchedShipmentPendingIncomingOrderList()!
                          .data![index];
                      return AnimationAllDirection(
                        delay: index * 20 + 200,
                        child: ShipmentPendingIncomingOrderComponent(
                          orderData: shipmentOrderData,
                          onPressesAccept: () {
                            orderController.selectedOrderId.value =
                                shipmentOrderData.orderId;
                            orderController.updateOrder(
                                context, shipmentOrderData.orderId, "accepted");

                                Future.delayed(Duration(milliseconds: 1600), () {
                              orderController
                                .fetchShipmentPendingIncomingOrder(shipmentId);
                            });
                            
                          },
                          onPressedReject: () async  {
                            orderController.selectedOrderId.value =
                                shipmentOrderData.orderId;
                            orderController.updateOrder(
                                context, shipmentOrderData.orderId, "rejected");
                                Future.delayed(Duration(milliseconds: 1600), () {
                              orderController
                                .fetchShipmentPendingIncomingOrder(shipmentId);
                            });
                          },
                        ),
                      );
                    },
                  ),

                  // Show loading spinner at the bottom when fetching more data
                  if (orderController
                          .onLoadingShipmentPendingIncomingOrder.value &&
                      orderController.currentPageShipmentPendingIncomingOrder >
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
            orderController.shipmentPendingOutgoingOrderScrollController,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Obx(() {
              if (orderController.onLoadingShipmentPendingOutgoingOrder.value &&
                  orderController.currentPageShipmentPendingOutgoingOrder ==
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
              if (orderController
                      .fetchedShipmentPendingOutgoingOrderList()!
                      .data!
                      .isEmpty &&
                  !orderController
                      .onLoadingShipmentPendingOutgoingOrder.value) {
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
                    itemCount: orderController
                        .fetchedShipmentPendingOutgoingOrderList()!
                        .data!
                        .length,
                    itemBuilder: (context, index) {
                      final shipmentOrderData = orderController
                          .fetchedShipmentPendingOutgoingOrderList()!
                          .data![index];
                      return AnimationAllDirection(
                        delay: index * 20 + 200,
                        child: ShipmentPendingOutgoingOrderComponent(
                          orderData: shipmentOrderData,
                          onPressedcancel: () {
                            orderController.selectedOrderId.value =
                                shipmentOrderData.orderId;
                            orderController.deleteOrder(
                                context, shipmentOrderData.orderId);
                            Future.delayed(Duration(milliseconds: 1600), () {
                              orderController.fetchShipmentPendingOutgoingOrder(
                                  shipmentId);
                            });
                          },
                        ),
                      );
                    },
                  ),

                  // Show loading spinner at the bottom when fetching more data
                  if (orderController
                          .onLoadingShipmentPendingOutgoingOrder.value &&
                      orderController.currentPageShipmentPendingOutgoingOrder >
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

class renterShipmentOrderToggleController extends GetxController {
  var isIncomingSelected = true.obs; // Default selection is "Accepted Orders"
}
