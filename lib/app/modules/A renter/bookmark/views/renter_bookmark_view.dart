import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raynaa_app/app/controllers/bookmark_controller.dart';
import 'package:raynaa_app/app/controllers/order_controller.dart';
import 'package:raynaa_app/app/core/components/items/shipment_pending_incoming_order_component.dart';
import 'package:raynaa_app/app/core/components/items/driver_search_shipment_component.dart';
import 'package:raynaa_app/app/core/components/items/renter_search_vehical_component.dart';
import 'package:raynaa_app/app/core/components/items/transportation_type_compoenet.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/components/others/robot_lottie_compoenet.dart';
import 'package:raynaa_app/app/core/components/others/raynaa_wait_animation.dart';
import 'package:raynaa_app/app/core/components/others/shimmer_component.dart';
import 'package:raynaa_app/app/core/components/others/wait_animation.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/models/order_model.dart';
import 'package:raynaa_app/app/models/pagination_model.dart';
import 'package:raynaa_app/app/models/trip_model.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20trips/controller/trip_controller.dart';
import 'package:raynaa_app/app/modules/A%20renter/home_page/controllers/renter_home_page_controller.dart';
import 'package:raynaa_app/app/modules/A%20renter/my%20shipment/views/renter_shipment_to_link_with_order_view.dart';

import 'package:raynaa_app/app/modules/A%20driver/home_page/controllers/home_page_controller.dart';
import 'package:raynaa_app/app/modules/A%20driver/orders/views/order_filter_view.dart';
import 'package:raynaa_app/app/modules/A%20renter/orders/controllers/renter_shipment_controller.dart';

class RenterBookmarkView extends GetView<HomeController> {
  final TripController bookmarkedTripController = Get.put(TripController());
  final RenterShipmentController renterShipmentController =
      Get.put(RenterShipmentController());
  final OrderController orderController = Get.find<OrderController>();
  final BookmarkController bookmarkController = Get.find<BookmarkController>();

  RenterBookmarkView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bookmarkedTripController.currentPageBookmarkedTrip = 1;
    bookmarkedTripController
        .fetchedBookmarkedTripList(PaginationModel<TripModel>(data: []));
    bookmarkedTripController.fetchBookmarkedTrips();
    return Scaffold(
      backgroundColor: MainColors.whiteColor,
      body: RefreshIndicator(
        color: MainColors.primaryColor,
        backgroundColor: MainColors.whiteColor,
        onRefresh: () async {
          bookmarkedTripController
              .fetchedBookmarkedTripList(PaginationModel<TripModel>(data: []));
          bookmarkedTripController.currentPageBookmarkedTrip = 1;
          bookmarkedTripController.fetchBookmarkedTrips();
        },
        child: Column(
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
                  placeHolderText(
                      text: StringAssetsConstants.favorite,
                      fontSize: 32.sp,
                      fontFamily: FontsFamilyAssetsConstants.extraBold),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                controller:
                    bookmarkedTripController.BookmarkedTripScrollController,
                child: Column(
                  children: [
                    Obx(() {
                      if (bookmarkedTripController
                              .onLoadingBookmarkedTrip.value &&
                          bookmarkedTripController.currentPageBookmarkedTrip ==
                              1) {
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
                      if (bookmarkedTripController
                              .fetchedBookmarkedTripList()!
                              .data!
                              .isEmpty &&
                          !bookmarkedTripController
                              .onLoadingBookmarkedTrip.value) {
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
                      return Column(
                        children: [
                          ListView.builder(
                            padding: EdgeInsets.zero,
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemCount: bookmarkedTripController
                                .fetchedBookmarkedTripList()!
                                .data!
                                .length,
                            itemBuilder: (context, index) {
                              final bookmarkedTripData =
                                  bookmarkedTripController
                                      .fetchedBookmarkedTripList()!
                                      .data![index];
                              return Padding(
                                padding: EdgeInsets.only(bottom: 10.h),
                                child: AnimationAllDirection(
                                  delay: index * 20 + 200,
                                  child: RenterSearchVehicalComponent(
                                    isBookmarked:
                                        bookmarkedTripData.isBookmarked,
                                    onPressedFavorite: () {
                                      bookmarkController.selectedItemId =
                                          bookmarkedTripData.tripId;
                                    },
                                    Trip: bookmarkedTripData,
                                    onPressedButton: () {
                                      HapticFeedback.heavyImpact();
                                      orderController.tripId.value =
                                          bookmarkedTripData.tripId;
                                      Get.to(
                                          RenterShipmentToLinkWithOrderView(tripId:  bookmarkedTripData.tripId,));
                                    },
                                  ),
                                ),
                              );
                            },
                          ),
                          if (bookmarkedTripController
                                  .onLoadingBookmarkedTrip.value &&
                              bookmarkedTripController
                                      .currentPageBookmarkedTrip >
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
