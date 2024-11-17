import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raynaa_app/app/core/components/shimmers/text_shimmer_animation_component.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/modules/home_page/controllers/home_page_controller.dart';
import 'package:raynaa_app/app/modules/profile/controllers/privace_policy_controller.dart';
import 'package:flutter_html/flutter_html.dart';

class PrivacyPolicyHtmlView extends GetView<HomeController> {
  PrivacyPolicyHtmlView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final PrivacyPolicyHtmlController controller =
        Get.put(PrivacyPolicyHtmlController());

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: SvgPicture.asset(
              ImagesConstants.background,
              fit: BoxFit.cover,
            ),
          ),
          Column(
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
                          'Privacy Policy', // Changed 'call us' to 'Privacy Policy'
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
                          if (controller.isLoading.value) {
                            return TextShimmerAnimation(
                              height: 16.h, // Height of each shimmer line
                              width: MediaQuery.of(context).size.width *
                                  0.95, // Adjust width as needed
                            );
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
        ],
      ),
    );
  }
}
