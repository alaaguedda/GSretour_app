import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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
import 'package:raynaa_app/app/modules/A%20driver/add%20trip/views/vehical_type_view.dart';

import 'package:raynaa_app/app/modules/A%20driver/home_page/controllers/home_page_controller.dart';

class TransportationTypeView extends GetView<HomeController> {
  TransportationTypeView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MainColors.whiteColor,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: MainColors.whiteColor,
        title: placeHolderText(text: StringAssetsConstants.chooseTransportationType, fontSize: 30.sp, fontFamily: FontsFamilyAssetsConstants.extraBold)
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // SizedBox(
            //   height: 50.h,
            // ),
            // GestureDetector(
            //     onTap: (){
            //       Get.to(VehicalTypeView());
            //     },
            //     child: AnimationAllDirection(
            //       direction: Direction.left,
            //       delay: 350,
            //       child: Center(
            //         child: TransportationTypeComponent(
            //           svgAsset: ImagesConstants.heavyTransportation,
            //         ),
            //       ),
            //     ),
            //   ),
            // SizedBox(
            //   height: 10.h,
            // ),
            // GestureDetector(
            //     onTap: (){
            //       Get.to(VehicalTypeView());
            //     },
            //     child: AnimationAllDirection(
            //       direction: Direction.left,
            //       delay: 370,
            //       child: TransportationTypeComponent(
            //         svgAsset: ImagesConstants.lightTransportation,
            //       ),
            //     ),
            //   ),
            // SizedBox(
            //   height: 10.h,
            // ),
            // GestureDetector(
            //     onTap: (){
            //       Get.to(VehicalTypeView());
            //     },
            //     child: AnimationAllDirection(
            //       direction: Direction.left,
            //       delay: 390,
            //       child: TransportationTypeComponent(
            //         svgAsset: ImagesConstants.peopleTransportation,
            //       ),
            //     ),
            //   ),
          ],
        ),
      ),
    );
  }
}
