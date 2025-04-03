import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raynaa_app/app/controllers/bookmark_controller.dart';
import 'package:raynaa_app/app/controllers/order_controller.dart';
import 'package:raynaa_app/app/core/components/items/shipment_pending_incoming_order_component.dart';
import 'package:raynaa_app/app/core/components/items/my_trip_compoenet.dart';
import 'package:raynaa_app/app/core/components/items/driver_search_shipment_component.dart';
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
    final BookmarkController bookmarkController = Get.find<BookmarkController>();

  final RenterShipmentController renterShipmentController =
      Get.put(RenterShipmentController());
  final OrderController orderController = Get.find<OrderController>();
  BookmarkView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    renterShipmentController.currentPageBookmarkedShipment = 1;
    renterShipmentController
        .fetchedBookmarkedShipmentList(PaginationModel<ShipmentModel>(data: []));
    renterShipmentController.fetchBookmarkedShipments();

    return Scaffold(
      backgroundColor: MainColors.whiteColor,
      
      body: RefreshIndicator(
        color: MainColors.primaryColor,
        backgroundColor: MainColors.whiteColor,
        onRefresh: () async {
          renterShipmentController.currentPageBookmarkedShipment = 1;
    renterShipmentController
        .fetchedBookmarkedShipmentList(PaginationModel<ShipmentModel>(data: []));
    renterShipmentController.fetchBookmarkedShipments();
        },
        child: Column(
          children: [
            SizedBox(height: 40.h,),
           Container(
              padding: EdgeInsets.symmetric(horizontal: 0.w, vertical: 14.h),
              width: double.infinity,
              color: MainColors.whiteColor,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  placeHolderText(
                      text: StringAssetsConstants.favorite,
                      fontSize: 32.sp,
                      fontFamily: FontsFamilyAssetsConstants.extraBold),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                controller: renterShipmentController.BookmarkedShipmentScrollController,
                child: Column(
                  children: [
                    Obx(() {
                      // Show shimmer list while loading (only on initial load)
                      if (renterShipmentController.onLoadingBookmarkedShipment.value &&
                          renterShipmentController.currentPageBookmarkedShipment == 1) {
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
                              .fetchedBookmarkedShipmentList()!
                              .data!
                              .isEmpty &&
                          !renterShipmentController.onLoadingBookmarkedShipment.value) {
                        return Column(
                          children: [
                            SizedBox(height: 200.h),
                            Container(
                              height: 600.h,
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
                                .fetchedBookmarkedShipmentList()!
                                .data!
                                .length,
                            itemBuilder: (context, index) {
                              final shipmentData = renterShipmentController
                                  .fetchedBookmarkedShipmentList()!
                                  .data![index];
                              return Padding(
                                padding: EdgeInsets.only(bottom: 10.h),
                                child: AnimationAllDirection(
                                  delay: index * 20 + 200,
                                  child: driverSearchShipmentComponent(
                                    onPressedFavorite: (){
                                      bookmarkController.selectedItemId = shipmentData.shipmentId;
                                    },
                                    shipmentData: shipmentData,
                                    isBookmarked: true,
                                    onPressedSendOrder: () {
                                      print(
                                          'this is shipment id ${shipmentData.shipmentId}');
                                      orderController.shipmentId.value =
                                          shipmentData.shipmentId;
                                      Get.to(TripToLinkWithOrderView(shipmentId: shipmentData.shipmentId,));
                                    },
                                  ),
                                ),
                              );
                            },
                          ),

                          // Show loading spinner at the bottom when fetching more data
                          if (renterShipmentController
                                  .onLoadingBookmarkedShipment.value &&
                              renterShipmentController.currentPageBookmarkedShipment > 1)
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
