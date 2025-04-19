import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/buttons/navigator_button.dart';
import 'package:raynaa_app/app/core/components/items/reminder_box.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/components/others/sign_in_sheet.dart';
import 'package:raynaa_app/app/core/components/others/snack_bar_custom.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/services/firebase_real_time.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20trips/controller/trip_controller.dart';
import 'package:raynaa_app/app/modules/A%20renter/add%20shipment/views/renter_add_shipment_view.dart';
import 'package:raynaa_app/app/modules/A%20renter/add%20shipment/views/renter_category_view.dart';
import 'package:raynaa_app/app/modules/A%20renter/home_page/controllers/renter_google_map_controller.dart';
import 'package:raynaa_app/app/modules/A%20renter/home_page/views/renter_follow_trip_view.dart';
import 'package:raynaa_app/app/modules/A%20renter/home_page/views/renter_shipments_to_follow.dart';
import 'package:raynaa_app/app/modules/A%20renter/my%20shipment/views/renter_my_shipment_view.dart';
import 'package:raynaa_app/app/modules/A%20renter/my%20shipment/views/renter_pending_shipment_view.dart';
import 'package:raynaa_app/app/modules/A%20renter/orders/controllers/renter_shipment_controller.dart';
import 'package:raynaa_app/app/modules/A%20renter/seek%20help/renter_search_vehical_view.dart.dart';
import 'package:raynaa_app/app/modules/A%20renter/seek%20help/renter_seek_help_view.dart';
import 'package:raynaa_app/app/modules/A%20driver/add%20trip/views/add_trip_view.dart';
import 'package:raynaa_app/app/modules/A%20driver/add%20trip/views/transportation_type_view.dart';
import 'package:raynaa_app/app/modules/A%20driver/add%20trip/views/vehical_type_view.dart';
import 'package:raynaa_app/app/modules/A%20driver/home_page/controllers/google_map_view_controller.dart';
import 'package:raynaa_app/app/modules/A%20driver/home_page/views/google_map_view.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20trips/views/my_trip_view.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20wallet/views/my_wallet_view.dart';
import 'package:raynaa_app/app/modules/A%20driver/search%20orders/views/search_view.dart';
import 'package:raynaa_app/app/modules/A%20driver/seek%20help/seek_help_view.dart'; // For SVG handling
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/controllers/user_controller.dart';
import 'package:raynaa_app/app/modules/spalash/views/splash_view.dart';

class RenterHomePageView extends StatelessWidget {
  final UserController userController = Get.find<UserController>();
  final TripController tripController = Get.put(TripController());
  final RenterShipmentController renterShipmentController =
      Get.put(RenterShipmentController());
  final GoogleMapViewController googleMapViewController =
      Get.put(GoogleMapViewController());
  final FirebaseRealTimeService firebaseRealTimeService =
      FirebaseRealTimeService();
  RenterHomePageView({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MainColors.whiteColor,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        flexibleSpace: Stack(
          children: [
            // Gradient background
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFFDADADA), // Light gray color
                    Color(0xFFF8F2EC), // Darker gray color
                  ],
                  begin: Alignment.centerRight,
                  end: Alignment.centerLeft,
                ),
              ),
            ),

            // Giant "G" letter
            Positioned(
              right: Get.locale?.languageCode == 'ar' ? 260.w : 0.w,
              bottom: -104.h, // adjust to position vertically
              child: Text(
                'G',
                style: TextStyle(
                  fontFamily: FontsFamilyAssetsConstants.bold,
                  fontSize: 250.sp, // oversized
                  fontWeight: FontWeight.bold,
                  color: Color.fromRGBO(200, 200, 200, 1)
                      .withOpacity(0.4), // subtle overlay
                ),
              ),
            ),
          ],
        ),
        elevation: 0,
        toolbarHeight: 120.0.h,
        title: Row(
          children: [
            Stack(
              children: [
                Obx(() {
                  if (userController.currentUser.value?.image != null) {
                    return ClipOval(
                      child: Container(
                        height: 60.r,
                        width: 60.r,
                        child: Image.network(
                          height: 60.h,
                          userController.currentUser.value!.image!,
                          fit: BoxFit
                              .cover, // Ensure the image fits well within the CircleAvatar
                        ),
                      ),
                    );
                  } else {
                    return ClipOval(
                      child: Container(
                        height: 60.r,
                        width: 60.r,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(1000),
                            color: Color.fromARGB(255, 242, 242, 242),
                            border:
                                Border.all(color: Colors.black, width: 3.w)),
                        child: Padding(
                          padding: EdgeInsets.all(8.0).r,
                          child: SvgPicture.asset(
                            color: Colors.black,
                            height: 40.h,
                            IconsConstatns.user,
                            fit: BoxFit
                                .cover, // Ensure the image fits well within the CircleAvatar
                          ),
                        ),
                      ),
                    );
                  }
                }),
                // Positioned(
                //   bottom: 2.h,
                //   right: 2.w,
                //   child: Container(
                //     width: 15.0.w,
                //     height: 15.0.h,
                //     decoration: BoxDecoration(
                //       color: Colors.green,
                //       shape: BoxShape.circle,
                //       border: Border.all(
                //         color: Colors.white,
                //         width: 2.0.w,
                //       ),
                //     ),
                //   ),
                // ),
              ],
            ),
            SizedBox(width: 10.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Obx(() {
                  final user = userController.currentUser.value;
                  if (user != null && user.name.isNotEmpty) {
                    return Text(
                      user.name,
                      style: TextStyle(
                        fontFamily: FontsFamilyAssetsConstants.extraBold,
                        fontSize: 20.sp,
                        fontWeight: FontWeight.bold,
                        color: const Color.fromARGB(255, 0, 0, 0),
                      ),
                    );
                  } else {
                    return placeHolderText(
                      text: StringAssetsConstants.guest,
                      fontSize: 20.sp,
                      fontFamily: FontsFamilyAssetsConstants.bold,
                    );
                  }
                }),
                Obx(() {
                  if (userController.isGuest.value) {
                    return SizedBox();
                  } else {
                    return Text(
                      StringAssetsConstants.renterAccount,
                      style: TextStyle(
                        fontFamily: FontsFamilyAssetsConstants.bold,
                        fontSize: 16.sp,
                        color: const Color.fromARGB(179, 0, 0, 0),
                      ),
                    );
                  }
                }),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                SizedBox(
                  width: 100.w,
                ),
              ],
            )
          ],
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(0.0.r),
        child: Column(
          children: [
            SizedBox(
              height: 50.h,
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AnimationAllDirection(
                          delay: 300,
                          direction: Direction.right,
                          child: NavigatorButton(
                              height: 176.h,
                              width: 180.w,
                              svgPath: IconsConstatns.MyTrip,
                              indicatorText: StringAssetsConstants.Myshipments,
                              onTap: () async {
                                if (userController.currentUser.value!.status !=
                                    "active") {
                                  SnackBarCustom(
                                          title: StringAssetsConstants.error,
                                          message: StringAssetsConstants
                                              .youCanNotDoThisProccessNowPleaseWaitUntilYourAccountIsActivated)
                                      .show();
                                  return;
                                }
                                renterShipmentController.currentPageShipment ==
                                    1;
                                Get.to(RenterMyShipmentView());
                              }),
                        ),
                        Obx(() {
                          final isGuest = userController.isGuest.value;
                          return AnimationAllDirection(
                            delay: 250,
                            direction: Direction.right,
                            child: NavigatorButton(
                              height: 176.h,
                              width: 180.w,
                              svgPath: IconsConstatns.addTrip,
                              indicatorText:
                                  StringAssetsConstants.addingShipment,
                              onTap: () {
                                if (userController.isGuest.value) {
                                  showsignInBottomSheet(context,
                                      onPressedConfirm: () {
                                    Get.offAll(SplashView());
                                  }, onPressedCancel: () {
                                    Get.back();
                                  });
                                } else if (userController
                                        .currentUser.value!.status !=
                                    "active") {
                                  SnackBarCustom(
                                          title: StringAssetsConstants.error,
                                          message: StringAssetsConstants
                                              .youCanNotDoThisProccessNowPleaseWaitUntilYourAccountIsActivated)
                                      .show();
                                } else {
                                  googleMapViewController.resetLocationData();
                                  googleMapViewController.setAccountType();
                                  Get.to(RenterCategoryView());
                                }
                              },
                            ),
                          );
                        })
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AnimationAllDirection(
                          delay: 400,
                          direction: Direction.right,
                          child: NavigatorButton(
                              height: 176.h,
                              width: 180.w,
                              svgPath: IconsConstatns.earth,
                              indicatorText: StringAssetsConstants.followTrip,
                              onTap: () {
                                if (userController.currentUser.value!.status !=
                                    "active") {
                                  SnackBarCustom(
                                          title: StringAssetsConstants.error,
                                          message: StringAssetsConstants
                                              .youCanNotDoThisProccessNowPleaseWaitUntilYourAccountIsActivated)
                                      .show();
                                  return;
                                }
                                Get.to(RenterShipmentsToFollow());
                                // SnackBarCustom(title: StringAssetsConstants.error, message: StringAssetsConstants.thisFeatureDoesNotWorkForNow).show();
                                // Get.to(RenterFolowTripView());
                              }),
                        ),
                        AnimationAllDirection(
                          direction: Direction.right,
                          delay: 350,
                          child: NavigatorButton(
                              height: 176.h,
                              width: 180.w,
                              svgPath: IconsConstatns.search,
                              indicatorText:
                                  StringAssetsConstants.searchForTrip,
                              onTap: () {
                                  if (userController.currentUser.value!.status !=
                                    "active") {
                                  SnackBarCustom(
                                          title: StringAssetsConstants.error,
                                          message: StringAssetsConstants
                                              .youCanNotDoThisProccessNowPleaseWaitUntilYourAccountIsActivated)
                                      .show();
                                  return;
                                }
                                renterShipmentController.currentPageShipment =
                                    1;
                                Get.to(RenterSearchVehicalView());
                              }),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 0.h,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AnimationAllDirection(
                          direction: Direction.right,
                          delay: 450,
                          child: NavigatorButton(
                              width: 380.w,
                              height: 150.h,
                              svgPath: IconsConstatns.MyTrip,
                              indicatorText:
                                  StringAssetsConstants.shipmentsOnWait,
                              onTap: () {
                                if (userController.currentUser.value!.status !=
                                    "active") {
                                  SnackBarCustom(
                                          title: StringAssetsConstants.error,
                                          message: StringAssetsConstants
                                              .youCanNotDoThisProccessNowPleaseWaitUntilYourAccountIsActivated)
                                      .show();
                                  return;
                                }
                                Get.to(RenterPendingShipmentView());
                              }),
                        )
                      ],
                    )
                    // AnimationAllDirection(
                    //   delay: 450,
                    //   direction: Direction.right,
                    //   child: NavigatorButton(
                    //       height: 176.h,
                    //       width: 380.w,
                    //       svgPath: IconsConstatns.seekHelp,
                    //       indicatorText: StringAssetsConstants.seekHelp,
                    //       onTap: () {
                    //         firebaseRealTimeService.getCurrentLocation();
                    //         firebaseRealTimeService.listenToLocation(16);
                    //         // Get.to(RenterSeekHelpView());
                    //       }),
                    // ),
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
