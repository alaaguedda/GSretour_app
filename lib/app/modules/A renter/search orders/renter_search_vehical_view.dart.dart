import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raynaa_app/app/core/components/items/driver_order_component.dart';
import 'package:raynaa_app/app/core/components/items/my_trip_compoenet.dart';
import 'package:raynaa_app/app/core/components/items/orders_component.dart';
import 'package:raynaa_app/app/core/components/items/transportation_type_compoenet.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/components/others/robot_lottie_compoenet.dart';
import 'package:raynaa_app/app/core/components/others/raynaa_wait_animation.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/models/pagination_model.dart';
import 'package:raynaa_app/app/modules/A%20renter/home_page/controllers/renter_home_page_controller.dart';

import 'package:raynaa_app/app/modules/A%20driver/home_page/controllers/home_page_controller.dart';
import 'package:raynaa_app/app/modules/A%20driver/orders/views/order_filter_view.dart';

class RenterSearchVehicalView extends GetView<RenterHomePageController> {
  RenterSearchVehicalView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MainColors.whiteColor,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: MainColors.whiteColor,
        title: placeHolderText(
            text:StringAssetsConstants.searchForVehical,
            fontSize: 30.sp,
            fontFamily: FontsFamilyAssetsConstants.extraBold),
      ),
      body: Padding(
        padding: EdgeInsets.all(0.0.r),
        child: SingleChildScrollView(
          child: Align(
            // Center the content horizontally
            alignment: Alignment.center,
            child: Column(
              children: [
                GestureDetector(
                  onTap: () {
                    Get.to(OrderFilterView());
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(16.0).r,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          width: 160.w,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16.r),
                            border: Border.all(
                                color: MainColors.primaryColor, width: 2.w),
                          ),
                          child: Center(
                            child: Row(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child:
                                      SvgPicture.asset(IconsConstatns.filter),
                                ),
                                placeHolderText(
                                    color: MainColors.primaryColor,
                                    text: 'فلتر الطلبات',
                                    fontSize: 20.sp,
                                    fontFamily: FontsFamilyAssetsConstants.bold)
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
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
                Column(
                  mainAxisAlignment:
                      MainAxisAlignment.center, // Center vertically
                  mainAxisSize: MainAxisSize.min, // Fit the size of children
                  children: List.generate(6, (index) {
                    return Column(
                      children: [
                        AnimationAllDirection(
                            direction: Get.locale?.languageCode == 'ar'
                                ? Direction.left
                                : Direction.left,
                            delay: index * 30 + 300,
                            child: OrdersComponent()),
                        SizedBox(
                            height: 16.h), // Add spacing between components
                      ],
                    );
                  }),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
