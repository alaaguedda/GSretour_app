import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';

class NotificationCompoenent extends StatelessWidget {
  NotificationCompoenent({
    super.key,
    required this.notificationType,
    required this.title,
    required this.content,
    required this.createdAt,
    required this.isRead,
  });

  final int notificationType; // Integer for notification type
  final String title;
  final String content;
  final String createdAt;
  final bool isRead;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Handle tap
      },
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 388.w,
              height: 110.h,
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(
                  color: isRead
                      ? Colors.grey.withOpacity(0.3)
                      : MainColors.primaryColor,
                  width: 1.r,
                ),
                borderRadius: BorderRadius.circular(25.r),
                boxShadow: isRead
                    ? null
                    : [
                        BoxShadow(
                          color: Colors.orange.withOpacity(0.4),
                          blurRadius: 8.r,
                          spreadRadius: 1.r,
                        ),
                      ],
              ),
              padding: EdgeInsets.only(left: 0.r, right: 0), // Space for icon
              child: Row(
                children: [
                  // Icon Container
                  Container(
                    width: 0.28 * 380.w, // 28% of the parent container width
                    height: 120.h, // Full height of the parent container
                    decoration: BoxDecoration(
                      gradient: isRead
                          ? LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                Colors.grey.withOpacity(0.5),
                                Colors.grey.withOpacity(0.3),
                              ],
                            )
                          : LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                Color.fromARGB(255, 248, 185,
                                    39), // Yellow gradient color 1
                                MainColors
                                    .primaryColor, // Primary color gradient
                              ],
                            ),
                            
                      borderRadius: Get.locale?.languageCode == 'ar'?BorderRadius.only(
                        topRight: Radius.circular(25.r),
                        bottomRight: Radius.circular(25.r)):BorderRadius.only(
                        topLeft: Radius.circular(25.r),
                        bottomLeft: Radius.circular(25.r)
                      ),
                    ),
                    child: Container(
                      height: 50.h,
                      width: 50.w,
                      alignment: Alignment.center, // Center the icon
                      child: SvgPicture.asset(
                        IconsConstatns.gsNotification, // Static icon path for this type
                        
                        height: 50.h, // Set a fixed size for the icon
                        width: 50.w, // Adjust width if necessary
                        fit: BoxFit
                            .contain, // Scale the icon to fit the container
                      ),
                    ),
                  ),

                  SizedBox(
                    width: 15.w,
                  ),
                  // Content
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              title,
                              style: TextStyle(
                                fontFamily:
                                    FontsFamilyAssetsConstants.extraBold,
                                fontSize: 19.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(8).r,
                              child: Text(
                                DateFormat('HH:mm').format(
                                  DateFormat('yyyy-MM-ddTHH:mm:ss.SSSSSSZ')
                                      .parse(createdAt),
                                ),
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 4.h,
                        ),
                        Row(
                          children: [
                            Container(
                              width: 240.w,
                              child: Text(
                                content,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontFamily: FontsFamilyAssetsConstants.bold,
                                  fontSize: 14.5.sp,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 2.h,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [],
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
