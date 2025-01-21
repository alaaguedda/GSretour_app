import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raynaa_app/app/core/components/items/notification_compoenent.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/images_constants.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/models/notification_compoenet.dart';

import 'package:raynaa_app/app/modules/A%20driver/home_page/controllers/home_page_controller.dart';
import 'package:raynaa_app/app/modules/A%20driver/home_page/views/home_page_view.dart';
import 'package:raynaa_app/app/routes/app_pages.dart';

class RenterNotificationView extends GetView<HomeController> {
  RenterNotificationView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Container(
              color: MainColors.whiteColor,
            ),
          ),
          Column(
            children: [
              SizedBox(height: 70.h),
              Container(
                height: 70.h,
                color: Colors
                    .transparent, // You can add a background color if needed
                child: Padding(
                  padding: const EdgeInsets.all(0.0),
                  child: Row(
                    textDirection: TextDirection.ltr,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // SizedBox(width: 68.w,),
                      SizedBox(
                        width: 60.w,
                      ),
                      Container(
                        child: Text(
                          StringAssetsConstants.notifications,
                          style: TextStyle(
                            fontSize: 25.sp,
                            fontFamily: FontsFamilyAssetsConstants.extraBold,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0).r,
                        child: Container(
                          height: 50.h,
                          width: 50.w,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.all(0.0),
                    child: Column(
                      children: [
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: List.generate(
                            13, // Number of NotificationModel widgets
                            (index) => AnimationAllDirection(
                              direction: Get.locale?.languageCode == 'ar'
                                  ? Direction.right
                                  : Direction.left,
                              delay: index * 30 + 300,
                              child: NotificationCompoenent(
                                notificationType: 1,
                                title: 'اعلان ادارة',
                                content: 'لقد فوت دفع الفواتير',
                                createdAt:
                                    "2024-01-15T14:30:00.000Z", // Use ISO 8601 if parsing is required
                                isRead: index == 1 || index == 0 ?false:true,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 100.h,
                        )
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
