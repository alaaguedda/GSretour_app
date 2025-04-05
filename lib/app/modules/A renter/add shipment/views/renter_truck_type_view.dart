import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:raynaa_app/app/core/components/items/shipment_pending_incoming_order_component.dart';
import 'package:raynaa_app/app/core/components/items/driver_search_shipment_component.dart';
import 'package:raynaa_app/app/core/components/items/renter_search_vehical_component.dart';
import 'package:raynaa_app/app/core/components/items/transportation_type_compoenet.dart';
import 'package:raynaa_app/app/core/components/items/truck_type_component.dart';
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
import 'package:raynaa_app/app/models/truck_model.dart';
import 'package:raynaa_app/app/modules/A%20driver/home_page/controllers/google_map_view_controller.dart';
import 'package:raynaa_app/app/modules/A%20driver/home_page/views/google_map_view.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20trips/controller/trip_controller.dart';
import 'package:raynaa_app/app/modules/A%20renter/add%20shipment/views/renter_add_shipment_view.dart';
import 'package:raynaa_app/app/modules/A%20renter/add%20shipment/views/renter_truck_type_view.dart';
import 'package:raynaa_app/app/modules/A%20renter/home_page/controllers/renter_home_page_controller.dart';
import 'package:raynaa_app/app/modules/A%20driver/home_page/controllers/home_page_controller.dart';
import 'package:raynaa_app/app/modules/A%20driver/orders/views/order_filter_view.dart';
import 'package:raynaa_app/app/modules/A%20renter/orders/controllers/renter_shipment_controller.dart';
import 'package:raynaa_app/app/modules/sign_in/controllers/truck_controller.dart';

class RenterTruckTypeView extends GetView<RenterHomePageController> {
  final TruckController truckController = Get.put(TruckController());
  final GoogleMapViewController googleMapViewController = Get.put(GoogleMapViewController());
  final RenterShipmentController renterShipmentController =
      Get.put(RenterShipmentController());

  final int subCategoryId;

  RenterTruckTypeView({
    Key? key,
    required this.subCategoryId,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    truckController.currentPageTruckType = 1;
    truckController.fetchedTruckTypeList(PaginationModel<TruckTypeModel>(data: []));
    truckController.fetchTruckTypes(subCategoryId);
    return Scaffold(
      backgroundColor: MainColors.whiteColor,
      body: RefreshIndicator(
        color: MainColors.primaryColor,
        backgroundColor: MainColors.whiteColor,
        onRefresh: () async {
          truckController.fetchedTruckTypeList(
              PaginationModel<TruckTypeModel>(data: []));
          truckController.currentPageTruckType =
              1; // Reset to the first page if needed

          // Call the fetch function to load new data
          truckController.fetchTruckTypes(subCategoryId);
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
                      text: StringAssetsConstants.chooseTransportationType,
                      fontSize: 32.sp,
                      fontFamily: FontsFamilyAssetsConstants.extraBold),
                  SizedBox(
                    width: 55.w,
                  )
                ],
              ),
            ),
            // Main Content
            Expanded(
              child: SingleChildScrollView(
                controller: truckController.TruckTypeScrollController,
                child: Column(
                  children: [
                    Obx(() {
                      // Show shimmer list while loading (only on initial load)
                      if (truckController.onLoadingTruckType.value &&
                          truckController.currentPageTruckType == 1) {
                        return Column(
                          children: [
                            SizedBox(height: 300.h,),
                            Center(
                              child: WaitAnimation(),
                            ),
                          ],
                        );
                      }
                      // If no truck types are available, display a message
                      if (truckController.fetchedTruckTypeList()!.data!.isEmpty && !truckController.onLoadingTruckType.value) {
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
                      // Display the list of truck types once loaded
                      return GridView.builder(
                        padding: EdgeInsets.zero,
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 0.w,
                          mainAxisSpacing: 10.h,
                          childAspectRatio: 0.85,
                        ),
                        itemCount: truckController.fetchedTruckTypeList()!.data!.length,
                        itemBuilder: (context, index) {
                          final TruckType =
                              truckController.fetchedTruckTypeList()!.data![index];
                          return GestureDetector(
                            onTap: () {
                              renterShipmentController.truckTypeId.value = TruckType.id;
                              renterShipmentController.fetchShipmentTypes();
                              Get.to(RenterAddShipmentView());
                              googleMapViewController.locationType.value = 0;
                              Get.to(GoogleMapView());
                            },
                            child: TruckTypeComponent(
                              truckType: TruckType,
                            ),
                          );
                        },
                      );
                    }),
                    if (truckController.onLoadingTruckType.value &&
                        truckController.currentPageTruckType > 1)
                      Padding(
                        padding: EdgeInsets.only(top: 16.h),
                        child: Center(child: WaitAnimation()),
                      ),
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
