import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/controllers/order_controller.dart';
import 'package:raynaa_app/app/core/components/items/renter_my_shipment_component.dart';
import 'package:raynaa_app/app/core/components/items/shipment_no_trip_component.dart';
import 'package:raynaa_app/app/core/components/items/shipment_pending_order_component.dart';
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

  RenterShipmentPendingOrderView({Key? key, required this.shipmentId})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    orderController.currentPageShipmentPendingOrder = 1;
    orderController
        .fetchedShipmentPendingOrderList(PaginationModel<OrderModel>(data: []));
    orderController.fetchShipmentPendingOrder(shipmentId);
    return Scaffold(
      backgroundColor: MainColors.whiteColor,
      body: RefreshIndicator(
        color: MainColors.primaryColor,
        backgroundColor: MainColors.whiteColor,
        onRefresh: () async {
          orderController.fetchedShipmentPendingOrderList(
              PaginationModel<OrderModel>(data: []));
          orderController.currentPageShipmentPendingOrder =
              1; // Reset to the first page if needed

          // Call the fetch function to load new data
          orderController.fetchShipmentPendingOrder(shipmentId);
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
                    text: StringAssetsConstants.selectAShipment,
                    fontSize: 32.sp,
                    fontFamily: FontsFamilyAssetsConstants.extraBold),
                SizedBox(
                  width: 55.w,
                )
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              controller: orderController.shipmentPendingOrderScrollController,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Obx(() {
                    if (orderController.onLoadingShipmentPendingOrder.value &&
                        orderController.currentPageShipmentPendingOrder == 1) {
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
                            .fetchedShipmentPendingOrderList()!
                            .data!
                            .isEmpty &&
                        !orderController.onLoadingShipmentPendingOrder.value) {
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
                              .fetchedShipmentPendingOrderList()!
                              .data!
                              .length,
                          itemBuilder: (context, index) {
                            final shipmentOrderData = orderController
                                .fetchedShipmentPendingOrderList()!
                                .data![index];
                            return AnimationAllDirection(
                              delay: index * 20 + 200,
                              child: ShipmentPendingOrderComponent(
                                orderData: shipmentOrderData,
                                onPressesAccept: () {
                                  orderController.selectedOrderId.value =
                                      shipmentOrderData.orderId;
                                  orderController.updateOrder(context,
                                      shipmentOrderData.orderId, "accepted");
                                },
                                onPressedReject: () {
                                  orderController.selectedOrderId.value =
                                      shipmentOrderData.orderId;
                                  orderController.updateOrder(context,
                                      shipmentOrderData.orderId, "rejected");
                                },
                              ),
                            );
                          },
                        ),

                        // Show loading spinner at the bottom when fetching more data
                        if (orderController
                                .onLoadingShipmentPendingOrder.value &&
                            orderController.currentPageShipmentPendingOrder > 1)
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
