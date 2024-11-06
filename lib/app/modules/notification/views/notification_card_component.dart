import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:intl/intl.dart';

import 'package:raynaa_app/app/models/notification_model.dart';
import 'package:raynaa_app/app/modules/company_details/controllers/company_detailed_controller.dart';
import 'package:raynaa_app/app/modules/company_details/views/company_detailed_view.dart';

class NotificationCardComponent extends StatelessWidget {
   NotificationCardComponent(
      {super.key,
      required this.notification,
      required this.deleteNotification,
      required this.isRead});
      final CompanyDetailedController companyDetailedController = Get.put(CompanyDetailedController());
  final NotificationModel notification;
  final bool isRead;
  final Function(int notificationId) deleteNotification;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        print(
            'this is urllllllllllllllllllllllllllllllllllllllllllllll ${notification.imagePath}');
            companyDetailedController.getCompanyDetails(notification.companyId!);
            Get.to(CompanyDetailedView(
            companyId: notification.companyId!,
            
          ));
      },
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 399.w,
              height: 120.h,
              decoration: BoxDecoration(
                color: Color.fromARGB(255, 255, 255, 255),
                border: Border.all(
                    color: isRead
                        ? MainColors.greyColor.withOpacity(0.3)
                        : MainColors.primaryColor.withOpacity(0.7),
                    width: 1.r),
                borderRadius: BorderRadius.circular(40.r),
              ),
              padding: EdgeInsets.all(7.r),
              child: Row(
                children: [
                  Container(
                      alignment: Alignment.center,
                      width: 60.r,
                      height: 60.r,
                      decoration: BoxDecoration(
                        gradient: isRead
                            ? LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  const Color.fromARGB(255, 88, 112, 122),
                                  const Color.fromARGB(255, 161, 197, 213)
                                      .withOpacity(0.3),
                                ],
                              )
                            : MainColors.primaryGradientColor,
                        borderRadius: BorderRadius.circular(1000.r),
                      ),
                      child: notification.imagePath == null
                          ? SvgPicture.asset(
                              //notification.iconLink ??
                              IconsConstatns.notification,
                            )
                          : SvgPicture.network(
                            color: MainColors.whiteColor,
                              notification.imagePath!,
                              placeholderBuilder: (BuildContext context) =>
                                  CircularProgressIndicator(), // Optional: placeholder widget while loading
                            )),
                  SizedBox(
                    width: 15.w,
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                            style: TextStyle(
                                fontSize: 19.sp,
                                fontFamily:
                                    FontsFamilyAssetsConstants.extraBold),
                            notification.title!),
                        SizedBox(
                          height: 4.h,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Container(
                              width: 280.w,
                              child: Text(
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                notification.content!,
                                style: TextStyle(
                                    fontFamily:
                                        FontsFamilyAssetsConstants.light,
                                    fontSize: 14.5.sp),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 2.h,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 8).r,
                              child: Container(
                                child: Text(
                                  style: TextStyle(
                                      fontFamily:
                                          FontsFamilyAssetsConstants.bold),
                                  DateFormat('HH:mm').format(
                                      DateFormat('yyyy-MM-ddTHH:mm:ss.SSSSSSZ')
                                          .parse(notification.createdAt!)),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
