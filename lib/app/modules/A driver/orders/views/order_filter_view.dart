import 'package:day_night_time_picker/lib/day_night_timepicker_android.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/buttons/primary_button.dart';
import 'package:raynaa_app/app/core/components/items/date_picker_widget.dart';
import 'package:raynaa_app/app/core/components/items/day_night_time_picker.dart';
import 'package:raynaa_app/app/core/components/items/duration_picker.dart';
import 'package:raynaa_app/app/core/components/others/custom_dropdown.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/models/truck_model.dart';
import 'package:raynaa_app/app/modules/A%20driver/home_page/controllers/google_map_view_controller.dart';
import 'package:raynaa_app/app/modules/A%20driver/home_page/views/google_map_view.dart';
import 'package:raynaa_app/app/modules/A%20driver/search%20orders/views/filtered_search_shipments.dart';
import 'package:raynaa_app/app/modules/sign_in/controllers/truck_controller.dart';

class OrderFilterView extends StatelessWidget {
  final GoogleMapViewController controller =
      Get.find<GoogleMapViewController>();
  final TruckController truckController = Get.find<TruckController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MainColors.whiteColor,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 18.r),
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
                                  text: StringAssetsConstants.search,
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
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                   SizedBox(height: 200.h,),
                    // Start Location TextField
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          children: [
                            SizedBox(
                              height: 20.h,
                            ),
                            Container(
                              height: 20.h,
                              width: 20.w,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  width: 3.w,
                                  color: MainColors.blackColor,
                                ),
                              ),
                            ),
                            SizedBox(height: 4.h), // Space before vertical lines
                            Column(
                              children: List.generate(
                                4, // Number of unconnected lines
                                (index) => Padding(
                                  padding: EdgeInsets.symmetric(vertical: 2.h),
                                  child: Container(
                                    height: 6.h, // Line height
                                    width: 2.w, // Line thickness
                                    color: Colors.grey,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(width: 8.w), // Space between box and TextField
                        Expanded(
                          child: AnimationAllDirection(
                            child: TextField(
                              style: TextStyle(
                                fontFamily: FontsFamilyAssetsConstants.bold,
                              ),
                              controller: controller.startLocationController,
                              readOnly: true,
                              decoration: InputDecoration(
                                labelText: StringAssetsConstants.startLocation,
                                labelStyle: TextStyle(
                                  fontFamily: FontsFamilyAssetsConstants.bold,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(18.r),
                                ),
                              ),
                              onTap: () {
                                controller.locationType.value =
                                    0; // Set type to start location
                                Get.to(() => GoogleMapView());
                              },
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 25.w,
                        )
                      ],
                    ),
              
                    // Space between start and end location rows
                    SizedBox(height: 0.h),
              
                    // End Location Row
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Column(
                          children: [
                            Column(
                              children: List.generate(
                                4, // Number of unconnected lines
                                (index) => Padding(
                                  padding: EdgeInsets.symmetric(vertical: 2.h),
                                  child: Container(
                                    height: 6.h, // Line height
                                    width: 2.w, // Line thickness
                                    color: Colors.grey,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 4.h), // Space before circle
                            Container(
                              height: 20.h,
                              width: 20.w,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.orange,
                              ),
                              child: Center(
                                child: Container(
                                  height: 14.h,
                                  width: 14.w,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: const Color.fromARGB(255, 255, 255, 255),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              height: 20.h,
                            ),
                          ],
                        ),
                        SizedBox(width: 8.w), // Space between circle and TextField
                        Expanded(
                          child: AnimationAllDirection(
                            delay: 500,
                            child: TextField(
                              style: TextStyle(
                                fontFamily: FontsFamilyAssetsConstants.bold,
                              ),
                              controller: controller.endLocationController,
                              readOnly: true,
                              decoration: InputDecoration(
                                labelText: StringAssetsConstants.endLocation,
                                labelStyle: TextStyle(
                                  fontFamily: FontsFamilyAssetsConstants.bold,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(18.r),
                                ),
                              ),
                              onTap: () {
                                controller.locationType.value =
                                    1; // Set type to end location
                                Get.to(() => GoogleMapView());
                              },
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 25.w,
                        )
                      ],
                    ),
                    SizedBox(
                      height: 50.h,
                    ),
                    // AnimationAllDirection(
                    //   direction: Direction.down,
                    //   child: Padding(
                    //     padding: const EdgeInsets.all(8.0).r,
                    //     child: Row(
                    //       mainAxisAlignment: MainAxisAlignment.center,
                    //       children: [
                    //         placeHolderText(
                    //             text: 'حدد وزن',
                    //             fontSize: 20.sp,
                    //             fontFamily: FontsFamilyAssetsConstants.extraBold)
                    //       ],
                    //     ),
                    //   ),
                    // ),
                    // AnimationAllDirection(
                    //   direction: Direction.down,
                    //   child: Row(
                    //     mainAxisAlignment: MainAxisAlignment.center,
                    //     children: [
                    //       CustomDropdown<CategoryModel>(
                    //         unClickable: truckController.onLoadingcategories.value,
                    //         dropdownKey: "category",
                    //         hintText: "Select Category",
                    //         items:
                    //             truckController.fetchedCategoryList.value?.data ?? [],
                    //         getName: (category) => category.name,
                    //         getId: (category) => category.id,
                    //         onChanged: (selectedCategory) {
                    //           truckController.categoryId.value = selectedCategory.id;
                    //           truckController.chosenCategoryName.value =
                    //               selectedCategory.name;
                    //         },
                    //       ),
                    //     ],
                    //   ),
                    // ),
                    SizedBox(
                      height: 20.h,
                    ),
                    // AnimationAllDirection(
                    //   direction: Direction.down,
                    //   delay: 450,
                    //   child: Divider(
                    //     color: MainColors.blackColor.withOpacity(0.4),
                    //     endIndent: 50.w,
                    //     indent: 50.w,
                    //   ),
                    // ),
                    // SizedBox(
                    //   height: 30.h,
                    // ),
                    // AnimationAllDirection(
                    //   direction: Direction.down,
                    //   delay: 500,
                    //   child: Row(
                    //     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    //     children: [
                    //       Column(
                    //         mainAxisAlignment: MainAxisAlignment.start,
                    //         children: [
                    //           placeHolderText(
                    //               text: StringAssetsConstants.tripDate,
                    //               fontSize: 20.sp,
                    //               fontFamily: FontsFamilyAssetsConstants.bold),
                    //           SizedBox(
                    //             height: 10.h,
                    //           ),
                    //           DatePickerWidget(),
                    //           SizedBox(
                    //             height: 20.h,
                    //           ),
                    //         ],
                    //       ),
                    //       Column(
                    //         mainAxisAlignment: MainAxisAlignment.start,
                    //         children: [
                    //           placeHolderText(
                    //               text: StringAssetsConstants.tripTime,
                    //               fontSize: 20.sp,
                    //               fontFamily: FontsFamilyAssetsConstants.bold),
                    //           SizedBox(
                    //             height: 10.h,
                    //           ),
                    //           CustomTimePicker(
                    //             onTimeSelected: (time) {},
                    //           ),
                    //           SizedBox(
                    //             height: 20.h,
                    //           ),
                    //         ],
                    //       )
                    //     ],
                    //   ),
                    // ),
                    SizedBox(
                      height: 260.h,
                    ),
              
                    PrimaryButton(
                        text: StringAssetsConstants.search,
                        onPressed: () {
                          Get.to(FilteredSearchShipments());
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
