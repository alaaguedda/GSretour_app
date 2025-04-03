import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/others/dialog_component.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/components/others/wait_animation.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/core/components/buttons/navigator_button.dart';
import 'package:raynaa_app/app/core/components/items/reminder_box.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/services/location_tracker_service.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/models/pagination_model.dart';
import 'package:raynaa_app/app/models/trip_model.dart';
import 'package:raynaa_app/app/modules/A%20driver/add%20trip/views/add_trip_view.dart';
import 'package:raynaa_app/app/modules/A%20driver/add%20trip/views/transportation_type_view.dart';
import 'package:raynaa_app/app/modules/A%20driver/home_page/controllers/google_map_view_controller.dart';
import 'package:raynaa_app/app/modules/A%20driver/home_page/controllers/home_page_controller.dart';
import 'package:raynaa_app/app/modules/A%20driver/home_page/views/google_map_view.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20trips/controller/trip_controller.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20trips/views/my_trip_view.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20wallet/views/my_wallet_view.dart';
import 'package:raynaa_app/app/modules/A%20driver/search%20orders/views/search_view.dart';
import 'package:raynaa_app/app/modules/A%20driver/seek%20help/seek_help_view.dart';
import 'package:raynaa_app/app/modules/sign_in/controllers/truck_controller.dart';
import 'package:raynaa_app/app/modules/sign_in/views/sign_in_as_driver_view.dart';
import 'package:raynaa_app/app/controllers/user_controller.dart'; // For SVG handling
import 'package:geolocator/geolocator.dart';

class HomeView extends StatelessWidget {
  final UserController userController = Get.find<UserController>();
  final TruckController truckController = Get.find<TruckController>();
  final GoogleMapViewController googleMapViewController =
      Get.find<GoogleMapViewController>();
  final TripController tripController = Get.put(TripController());

  final HomeController homeController = Get.put(HomeController());
  HomeView({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool isActive = userController.currentUser.value!.status! == "active";
    bool isInActive = userController.currentUser.value!.status! == "inactive";
    return Scaffold(
      backgroundColor: MainColors.whiteColor,
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                MainColors.primaryColor, // Orange color
                MainColors.shadeColor, // Light orange color
              ],
              begin: Alignment.centerRight,
              end: Alignment.centerLeft,
            ),
          ),
        ),
        elevation: 0,
        toolbarHeight: 100.0.h,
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
                    return Container(
                      height: 60.r,
                      width: 60.r,
                      child: Image.asset(
                        height: 60.h,
                        ImagesConstants.driverFace,
                        fit: BoxFit
                            .cover, // Ensure the image fits well within the CircleAvatar
                      ),
                    );
                  }
                }),
                Positioned(
                  bottom: 2.h,
                  right: 2.w,
                  child: Container(
                    width: 15.0.w,
                    height: 15.0.h,
                    decoration: BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white,
                        width: 2.0.w,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(width: 10.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  userController.currentUser.value!.name,
                  style: TextStyle(
                    fontFamily: FontsFamilyAssetsConstants.extraBold,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(
                  StringAssetsConstants.driver,
                  style: TextStyle(
                    fontFamily: FontsFamilyAssetsConstants.bold,
                    fontSize: 16.sp,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                SizedBox(
                  width: 100.w,
                ),
                Container(
                  child: Column(
                    children: [
                      placeHolderText(
                        color: Colors.black.withOpacity(0.5),
                          text: StringAssetsConstants.accountState,
                          fontSize: 19.sp,
                          fontFamily: FontsFamilyAssetsConstants.bold),
                      placeHolderText(
                        color: Colors.black.withOpacity(0.5),
                          text: isActive
                              ? StringAssetsConstants.active
                              : StringAssetsConstants.inActive,
                          fontSize: 24.sp,
                          fontFamily: FontsFamilyAssetsConstants.bold),
                    ],
                  ),
                ),
              ],
            )
          ],
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(2.0.r),
        child: Column(
          children: [
            SizedBox(
              height: 50.h,
            ),
            // Obx(() {
            //   return homeController.isReminderVisible.value
            //       ? ReminderBox(
            //           title: 'تذكير',
            //           description: StringAssetsConstants.youHaveToAddYourPaper,
            //           buttonText: StringAssetsConstants.completeFiles,
            //           onClose: () {
            //             homeController.isReminderVisible.value = false;
            //           })
            //       : SizedBox();
            // }),
            SizedBox(height: 40.h),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AnimationAllDirection(
                          delay: 400,
                          direction: Direction.right,
                          child: NavigatorButton(
                              height: 160.h,
                              width: 180.w,
                              svgPath: IconsConstatns.MyTrip,
                              indicatorText: StringAssetsConstants.myTrips,
                              onTap: () {
                                tripController.currentPageMyTrip = 1;

                                Get.to(MyTripView());
                              }),
                        ),
                        AnimationAllDirection(
                          delay: 450,
                          direction: Direction.right,
                          child: NavigatorButton(
                              height: 160.h,
                              width: 180.w,
                              svgPath: IconsConstatns.addTrip,
                              indicatorText: StringAssetsConstants.addTrip,
                              onTap: () {
                                userController.currentUser.value!.truck != null
                                    ? Get.to(AddTripView())
                                    : showCustomDialog(context,
                                        dialogText: "need truck",
                                        dialogTextColor: Colors.black,
                                        dialogBackgroundColor: Colors.white,
                                        dialogBorderColor: Colors.black,
                                        buttonText1: "yes",
                                        buttonTextColor1: Colors.white,
                                        buttonBackgroundColor1:
                                            MainColors.primaryColor,
                                        buttonText2: "cancel",
                                        buttonTextColor2: Colors.black,
                                        onPressedButton1: () {
                                        truckController.fetchcategories();
                                        userController.createTruckState.value =
                                            true;
                                        Get.offAll(SignInAsDriverView());
                                      }, onPressedButton2: () {
                                        Get.back();
                                      });
                              }),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AnimationAllDirection(
                          delay: 550,
                          direction: Direction.right,
                          child: Obx(() {
                            if (googleMapViewController
                                .onFetchingRawCurrentPositon.value) {
                              return Padding(
                                padding: EdgeInsets.all(8.0.r),
                                child: Container(
                                  height: 160.h,
                                  width: 180.w,
                                  child: WaitAnimation(),
                                ),
                              );
                            } else {
                              return NavigatorButton(
                                  height: 160.h,
                                  width: 180.w,
                                  svgPath: IconsConstatns.seekHelp,
                                  indicatorText: StringAssetsConstants.seekHelp,
                                  onTap: () async {
                                    if (await googleMapViewController
                                        .checkLocationPermission()) {
                                      if (tripController
                                              .seekHelpLocation.value !=
                                          null) {
                                        Get.to(SeekHelpView(
                                          seekHelpLocation: tripController
                                              .seekHelpLocation.value!,
                                        ));
                                      } else {
                                        tripController.seekHelpLocation.value =
                                            await googleMapViewController
                                                .RawGetCurrentPosition();
                                        if (tripController
                                                .seekHelpLocation.value !=
                                            null) {
                                          Get.to(SeekHelpView(
                                            seekHelpLocation: tripController
                                                .seekHelpLocation.value!,
                                          ));
                                        }
                                      }
                                    } else {
                                      // Show dialog to remind user to enable location permission
                                      showCustomDialog(
                                        context,
                                        dialogText: StringAssetsConstants
                                            .LocationPermissionIsRequiredOpenSettings,
                                        dialogTextColor: Colors.black,
                                        dialogBackgroundColor: Colors.white,
                                        dialogBorderColor: Colors.black,
                                        buttonText1:
                                            StringAssetsConstants.settings,
                                        buttonTextColor1: Colors.white,
                                        buttonBackgroundColor1:
                                            MainColors.primaryColor,
                                        buttonText2:
                                            StringAssetsConstants.cancel,
                                        buttonTextColor2: Colors.black,
                                        onPressedButton1: () async {
                                          Get.back();
                                          await Geolocator.openAppSettings();
                                        },
                                        onPressedButton2: () {
                                          Get.back();
                                        },
                                      );
                                    }
                                  });
                            }
                          }),
                        ),
                        AnimationAllDirection(
                          direction: Direction.right,
                          delay: 500,
                          child: NavigatorButton(
                              height: 160.h,
                              width: 180.w,
                              svgPath: IconsConstatns.search,
                              indicatorText: StringAssetsConstants.search,
                              onTap: () {
                                Get.to(SearchView());
                              }),
                        ),
                      ],
                    )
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
