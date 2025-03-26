import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/models/notification_model.dart';

class NotificationCompoenent extends StatelessWidget {
  final NotificationModel notificationData;
  NotificationCompoenent({
    Key? key,
    required this.notificationData,
  });

  @override
  Widget build(BuildContext context) {
    bool isAdmin = false;
    bool isProfileActivated = false;
    bool isProfileDeactivated = false;
    bool isProfileDisActivated = false;
    bool isTripUpdated = false;
    bool isShipmentUpdated = false;
    bool isWalletCharged = false;
    bool isInvoicePaid = false;
    bool isDriverReceivedOrder = false;
    bool isRenterReceivedOrder = false;
    bool isDriverReviewed = false;

    if (notificationData.type == 0) {
      isAdmin = true;
    } else if (notificationData.type == 1) {
      if (notificationData.metadata['status'] == "active") {
        isProfileActivated = true;
      } else if (notificationData.metadata['status'] == "inactive") {
        isProfileDisActivated = true;
      }
    } else if (notificationData.type == 2) {
      isTripUpdated = true;
    } else if (notificationData.type == 3) {
      isShipmentUpdated = true;
    } else if (notificationData.type == 6) {
      if (notificationData.metadata['status'] == "paid") {
        if (notificationData.metadata['type'] == "wallet") {
          isWalletCharged = true;
        } else if (notificationData.metadata['type'] == "invoice") {
          isInvoicePaid = true;
        }
      }
    } else if (notificationData.type == 4) {
      if (notificationData.metadata.containsKey('trip_id')) {
        isDriverReceivedOrder = true;
      } else if (notificationData.metadata.containsKey('shipment_id')) {
        isRenterReceivedOrder = true;
      }
    } else if (notificationData.type == 5) {
      isDriverReviewed = true;
    }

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
                  color: notificationData.isRead
                      ? Colors.grey.withOpacity(0.3)
                      : MainColors.primaryColor,
                  width: 1.r,
                ),
                borderRadius: BorderRadius.circular(25.r),
                boxShadow: notificationData.isRead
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
                      gradient: notificationData.isRead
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
                      borderRadius: Get.locale?.languageCode == 'ar'
                          ? BorderRadius.only(
                              topRight: Radius.circular(25.r),
                              bottomRight: Radius.circular(25.r))
                          : BorderRadius.only(
                              topLeft: Radius.circular(25.r),
                              bottomLeft: Radius.circular(25.r)),
                    ),
                    child: Container(
                      height: 50.h,
                      width: 50.w,
                      alignment: Alignment.center, // Center the icon
                      child: SvgPicture.asset(
                        IconsConstatns
                            .gsNotification, // Static icon path for this type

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
                              notificationData.title,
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
                                      .parse(notificationData.createdAt),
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
                                notificationData.content,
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
