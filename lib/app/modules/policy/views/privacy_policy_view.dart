import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raynaa_app/app/core/components/others/wait_animation.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/modules/A%20renter/profile/controllers/privace_policy_controller.dart';
import 'package:raynaa_app/app/modules/policy/controllers/privacy_controller.dart';

class PrivacyPolicyHtmlView extends StatelessWidget {
  final PrivacyController controller =
        Get.put(PrivacyController());
  PrivacyPolicyHtmlView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    

    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 70.h),
          Container(
            height: 62.h,
            color: Colors
                .transparent, // You can add a background color if needed
            child: Padding(
              padding: const EdgeInsets.all(8.0).r,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                      width: 35.w,
                      child: IconButton(
                        onPressed: () {
                          Get.back();
                        },
                        icon: Icon(
                          Icons.arrow_back,
                          size: 40.h,
                        ),
                      )),
                  Container(
                    width: 200.w,
                    child: Text(
                      StringAssetsConstants.privacyPolicy, // Changed 'call us' to 'Privacy Policy'
                      style: TextStyle(
                        fontSize: 25.sp,
                        fontFamily: FontsFamilyAssetsConstants.extraBold,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  Container(
                    width: 0.w,
                  ),
                ],
              ),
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
