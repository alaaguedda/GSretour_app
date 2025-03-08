import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raynaa_app/app/controllers/order_controller.dart';
import 'package:raynaa_app/app/core/components/items/shipment_order_component.dart';
import 'package:raynaa_app/app/core/components/items/my_trip_compoenet.dart';
import 'package:raynaa_app/app/core/components/items/orders_component.dart';
import 'package:raynaa_app/app/core/components/items/search_orders_component.dart';
import 'package:raynaa_app/app/core/components/items/transportation_type_compoenet.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/components/others/robot_lottie_compoenet.dart';
import 'package:raynaa_app/app/core/components/others/raynaa_wait_animation.dart';
import 'package:raynaa_app/app/core/components/others/snack_bar_custom.dart';
import 'package:raynaa_app/app/core/components/others/wait_animation.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/models/pagination_model.dart';
import 'package:raynaa_app/app/models/shipment_model.dart';

import 'package:raynaa_app/app/modules/A%20driver/home_page/controllers/home_page_controller.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20trips/controller/trip_controller.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20trips/views/trip_to_link_with_order_view.dart';
import 'package:raynaa_app/app/modules/A%20driver/orders/views/order_filter_view.dart';
import 'package:raynaa_app/app/modules/A%20renter/orders/controllers/renter_shipment_controller.dart';

class BookmarkView extends GetView<HomeController> {
  final RenterShipmentController renterShipmentController =
      Get.put(RenterShipmentController());
  final OrderController orderController = Get.put(OrderController());
  BookmarkView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    renterShipmentController.currentPageShipment = 1;
    renterShipmentController
        .fetchedShipmentList(PaginationModel<ShipmentModel>(data: []));
    renterShipmentController.fetchShipments();

    return Scaffold(
      backgroundColor: MainColors.whiteColor,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: MainColors.whiteColor,
        title: placeHolderText(
            text: StringAssetsConstants.favorite,
            fontSize: 30.sp,
            fontFamily: FontsFamilyAssetsConstants.extraBold),
      ),
      body: RefreshIndicator(
        color: MainColors.primaryColor,
        backgroundColor: MainColors.whiteColor,
        onRefresh: () async {
          renterShipmentController.currentPageShipment = 1;
          renterShipmentController
              .fetchedShipmentList(PaginationModel<ShipmentModel>(data: []));
          renterShipmentController.fetchShipments();
        },
        child: Column(
          children: [
            // Padding(
            //   padding:  EdgeInsets.only(bottom: 22.r,right: 18.r,left: 18.r),
            //   child: Row(
            //     children: [
            //       placeHolderText(
            //           text: 'جميع العروض',
            //           fontSize: 20.sp,
            //           fontFamily: FontsFamilyAssetsConstants.bold)
            //     ],
            //   ),
            // ),
            Expanded(
              child: SingleChildScrollView(
                controller: renterShipmentController.ShipmentScrollController,
                child: Column(
                  children: [
                    Obx(() {
                      // Show shimmer list while loading (only on initial load)
                      if (renterShipmentController.onLoadingShipment.value &&
                          renterShipmentController.currentPageShipment == 1) {
                        // return Column(
                        //   children: List.generate(
                        //     6, // 6 shimmer placeholders
                        //     (index) => Padding(
                        //       padding: const EdgeInsets.all(8.0),
                        //       child: ShimmerComponent(
                        //         borderRadius: 32.r,
                        //         height: 250.h,
                        //         width: 390.w,
                        //       ),
                        //     ),
                        //   ),
                        // );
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

                      // If no trips are available, display a message
                      if (renterShipmentController
                              .fetchedShipmentList()!
                              .data!
                              .isEmpty &&
                          !renterShipmentController.onLoadingShipment.value) {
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

                      // Display the list of trips once loaded
                      return Column(
                        children: [
                          ListView.builder(
                            padding: EdgeInsets.zero,
                            shrinkWrap:
                                true, // Prevents ListView from taking infinite space
                            physics:
                                NeverScrollableScrollPhysics(), // Disable ListView scrolling
                            itemCount: renterShipmentController
                                .fetchedShipmentList()!
                                .data!
                                .length,
                            itemBuilder: (context, index) {
                              final shipmentData = renterShipmentController
                                  .fetchedShipmentList()!
                                  .data![index];
                              return Padding(
                                padding: EdgeInsets.only(bottom: 10.h),
                                child: AnimationAllDirection(
                                  delay: index * 20 + 200,
                                  child: OrdersComponent(
                                    shipmentData: shipmentData,
                                    onPressedSendOrder: () {
                                      SnackBarCustom(
                                              title: 'shipmentid',
                                              message:
                                                  'this is shipment id ${shipmentData.shipmentId}')
                                          .show();
                                      print(
                                          'this is shipment id ${shipmentData.shipmentId}');
                                      orderController.shipmentId.value =
                                          shipmentData.shipmentId;
                                      Get.to(TripToLinkWithOrderView());
                                    },
                                  ),
                                ),
                              );
                            },
                          ),

                          // Show loading spinner at the bottom when fetching more data
                          if (renterShipmentController
                                  .onLoadingShipment.value &&
                              renterShipmentController.currentPageShipment > 1)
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
