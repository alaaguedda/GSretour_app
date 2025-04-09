import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/components/others/wait_animation.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/A%20renter/profile/controllers/privace_policy_controller.dart';
import 'package:raynaa_app/app/modules/policy/controllers/privacy_controller.dart';

class PrivacyPolicyHtmlView extends StatelessWidget {
  final PrivacyController controller =
        Get.put(PrivacyController());
  PrivacyPolicyHtmlView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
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
                            text: StringAssetsConstants.privacyPolicy,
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
              child: Padding(
                padding: EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Obx(() {
                      if (controller.isLoadingPrivacyPolicy.value) {
                        return WaitAnimation();
                      } else {
                        return Html(
                          data: controller.privacyPolicyHtml.value,
                          style: {
                            "body": Style(
                              fontFamily: FontsFamilyAssetsConstants.bold,
                              fontSize: FontSize(18.sp),
                              color: Colors
                                  .black, // Ensure content is visible on the background
                            ),
                          },
                        );
                      }
                    }),
      
                    SizedBox(
                        height: 100
                            .h), // Space to avoid overlap with other content
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
