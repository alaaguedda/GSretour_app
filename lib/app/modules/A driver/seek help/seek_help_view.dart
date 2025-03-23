import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:raynaa_app/app/core/components/items/shipment_pending_incoming_order_component.dart';
import 'package:raynaa_app/app/core/components/items/my_trip_compoenet.dart';
import 'package:raynaa_app/app/core/components/items/driver_search_shipment_component.dart';
import 'package:raynaa_app/app/core/components/items/seek_help_component.dart';
import 'package:raynaa_app/app/core/components/items/transportation_type_compoenet.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/components/others/robot_lottie_compoenet.dart';
import 'package:raynaa_app/app/core/components/others/raynaa_wait_animation.dart';
import 'package:raynaa_app/app/core/components/others/wait_animation.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/services/url_launching_service.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/models/pagination_model.dart';
import 'package:raynaa_app/app/models/trip_model.dart';

import 'package:raynaa_app/app/modules/A%20driver/home_page/controllers/home_page_controller.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20trips/controller/trip_controller.dart';

class SeekHelpView extends GetView<HomeController> {
  final LatLng seekHelpLocation;
  final TripController tripController = Get.put(TripController());

  SeekHelpView({Key? key, required this.seekHelpLocation}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    tripController
        .fetchedSeekHelpTripList(PaginationModel<TripModel>(data: []));
    tripController.currentPageSeekHelpTrip = 1;
    tripController.fetchSeekHelpTrips();
    return Scaffold(
      backgroundColor: Colors.white,
      body: RefreshIndicator(
        color: MainColors.primaryColor,
        backgroundColor: MainColors.whiteColor,
        onRefresh: () async {
          tripController
              .fetchedSeekHelpTripList(PaginationModel<TripModel>(data: []));
          tripController.currentPageSeekHelpTrip = 1;

          // Call the fetch function to load new data
          tripController.fetchSeekHelpTrips();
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
                          text: StringAssetsConstants.seekHelp,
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
                controller: tripController.seekHelpTripScrollController,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Obx(() {
                      // Show shimmer list while loading (only on initial load)
                      if (tripController.onLoadingSeekHelpTrip.value &&
                          tripController.currentPageSeekHelpTrip == 1) {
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

                      // If no SeekHelpTrips are available, display a message
                      if (tripController
                              .fetchedSeekHelpTripList()!
                              .data!
                              .isEmpty &&
                          !tripController.onLoadingSeekHelpTrip.value) {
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

                      // Display the list of SeekHelpTrips once loaded
                      return Column(
                        children: [
                          ListView.builder(
                            padding: EdgeInsets.zero,
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemCount: tripController
                                .fetchedSeekHelpTripList()!
                                .data!
                                .length,
                            itemBuilder: (context, index) {
                              final seekHelpTripData = tripController
                                  .fetchedSeekHelpTripList()!
                                  .data![index];
                              return Padding(
                                padding: EdgeInsets.only(bottom: 10.h),
                                child: AnimationAllDirection(
                                    delay: index * 20 + 200,
                                    child: SeekHelpComponent(
                                      tripData: seekHelpTripData,
                                      onPressedCall: () {
                                        launchPhoneApp(
                                            seekHelpTripData.driver!.phone);
                                      },
                                    )),
                              );
                            },
                          ),

                          // Show loading spinner at the bottom when fetching more data
                          if (tripController.onLoadingSeekHelpTrip.value &&
                              tripController.currentPageSeekHelpTrip > 1)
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
