import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/models/notification_model.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20trips/views/trip_pending_order_view.dart';
import 'package:raynaa_app/app/modules/A%20driver/my%20wallet/views/my_wallet_view.dart';
import 'package:raynaa_app/app/modules/A%20driver/orders/views/trip_detail_view.dart';
import 'package:raynaa_app/app/modules/A%20renter/my%20shipment/views/renter_shipment_pending_order_view.dart';
import 'package:raynaa_app/app/modules/A%20renter/trips/views/renter_trip_detail_view.dart';

class NotificationCompoenent extends StatelessWidget {
  final NotificationModel notificationData;
  NotificationCompoenent({
    Key? key,
    required this.notificationData,
  });

  @override
  Widget build(BuildContext context) {
    int? tripId;
    int? shipmentId;
    String iconPath = getNotificationIcon(notificationData);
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

    switch (notificationData.type) {
      case 0:
        isAdmin = true;
        break;
      case 1:
        if (notificationData.metadata['status'] == "active") {
          isProfileActivated = true;
        } else {
          isProfileDeactivated = true;
        }
        break;
      case 2:
        isTripUpdated = true;
        tripId =
            int.tryParse(notificationData.metadata['trip_id'].toString()) ?? 0;
        // get to the renter trip detail page
        break;
      case 3:
        isShipmentUpdated = true;
        shipmentId =
            int.tryParse(notificationData.metadata['shipment_id'].toString()) ??
                0;
        // get to the renter shipment detail page
        break;
      case 4:
        if (notificationData.metadata.containsKey('trip_id')) {
          tripId =
              int.tryParse(notificationData.metadata['trip_id'].toString()) ??
                  0;
          // get to trip orders page
          if (notificationData.metadata['status'] == "rejected") {
            isRenterReceivedOrder = false;
          } else if (notificationData.metadata['status'] == "accepted") {
            isDriverReceivedOrder = true;
          } else {
            isRenterReceivedOrder = true;
          }
        } else if (notificationData.metadata.containsKey('shipment_id')) {
          shipmentId = int.tryParse(
                  notificationData.metadata['shipment_id'].toString()) ??
              0;
          // get shipment trip page
          if (notificationData.metadata['status'] == "rejected") {
            isRenterReceivedOrder = false;
          } else if (notificationData.metadata['status'] == "accepted") {
            isDriverReceivedOrder = true;
          } else {
            isRenterReceivedOrder = true;
          }
        } else {
          isRenterReceivedOrder = true;
        }
        break;
      case 5:
        isDriverReviewed = true;
        tripId =
            int.tryParse(notificationData.metadata['trip_id'].toString()) ?? 0;
        // get to trip detail
        break;
      case 6:
        if (notificationData.metadata['status'] == "paid") {
          if (notificationData.metadata['type'] == "wallet") {
            isWalletCharged = true;
            // get to the wallet page
          } else {
            isInvoicePaid = true;
            // get to the wallet page cause it also containes invoices
          }
        }
        break;
      default:
        break;
    }
    void navigateToPage() {
      switch (notificationData.type) {
        case 0:
          print('admin'); // Navigate to admin notifications
          break;
        case 1:
          if (notificationData.metadata['status'] == "active") {
            print('profile active'); // Navigate to profile activation
          } else {
            print('profile inactive'); // Navigate to profile deactivation
          }
          break;
        case 2:
          tripId =
              int.tryParse(notificationData.metadata['trip_id'].toString()) ??
                  0;
          Get.to(() => RenterTripDetailView(
              tripId: tripId!)); // Navigate to renter trip detail page
          break;
        case 3:
          shipmentId = int.tryParse(
                  notificationData.metadata['shipment_id'].toString()) ??
              0;
          // Get.to(() => rentershipmentdet(shipmentId: shipmentId)); // Navigate to renter shipment detail
          break;
        case 4:
          if (notificationData.metadata.containsKey('trip_id')) {
            tripId =
                int.tryParse(notificationData.metadata['trip_id'].toString()) ??
                    0;
            Get.to(() => TripPendingOrderView(
                tripId: tripId!)); // Navigate to trip orders page
          } else if (notificationData.metadata.containsKey('shipment_id')) {
            shipmentId = int.tryParse(
                    notificationData.metadata['shipment_id'].toString()) ??
                0;
            Get.to(() => RenterShipmentPendingOrderView(
                shipmentId: shipmentId!)); // Navigate to shipment trip page
          } else {
            print('this is order'); // Default order page
          }
          break;
        case 5:
          tripId =
              int.tryParse(notificationData.metadata['trip_id'].toString()) ??
                  0;
          Get.to(() =>
              TripDetailView(tripId: tripId!)); // Navigate to trip detail page
          break;
        case 6:
          if (notificationData.metadata['status'] == "paid") {
            if (notificationData.metadata['type'] == "wallet") {
              Get.to(() => MyWalletView()); // Navigate to wallet page
            } else {
              Get.to(() =>
                  MyWalletView()); // Navigate to invoices in the wallet page
            }
          }
          break;
        default:
          print('hi'); // Default fallback page
          break;
      }
    }

    return GestureDetector(
      onTap: navigateToPage,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 398.w,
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
                    width: 0.20 * 380.w, // 28% of the parent container width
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
                        iconPath, // Static icon path for this type
                        color: Colors.white,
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
                            Container(
                              width: 240.w,
                              child: Text(
                                overflow: TextOverflow.ellipsis,
                                notificationData.title,
                                style: TextStyle(
                                  fontFamily:
                                      FontsFamilyAssetsConstants.extraBold,
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.bold,
                                ),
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
                              width: 260.w,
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

  String getNotificationIcon(NotificationModel notificationData) {
    switch (notificationData.type) {
      case 0:
        return IconsConstatns.gsNotification; // Admin notification
      case 1:
        return (notificationData.metadata['status'] == "active")
            ? IconsConstatns.userActivate
            : IconsConstatns.warningSign;
      case 2:
        return IconsConstatns.tripUpdate;
      case 3:
        return IconsConstatns.shipmentUpdate;
      case 4:
        if (notificationData.metadata.containsKey('trip_id')) {
          if (notificationData.metadata['status'] == "rejected") {
            return IconsConstatns.orderDecline;
          } else if (notificationData.metadata['status'] == "accepted") {
            return IconsConstatns.orderAccept;
          } else {
            return IconsConstatns.orderReceived;
          }
        } else if (notificationData.metadata.containsKey('shipment_id')) {
          if (notificationData.metadata['status'] == "rejected") {
            return IconsConstatns.orderDecline;
          } else if (notificationData.metadata['status'] == "accepted") {
            return IconsConstatns.orderAccept;
          } else {
            return IconsConstatns.orderReceived;
          }
        } else {
          return IconsConstatns.orderReceived;
        }
      case 5:
        return IconsConstatns.review;
      case 6:
        if (notificationData.metadata['status'] == "paid") {
          return (notificationData.metadata['type'] == "wallet")
              ? IconsConstatns.walletCharged
              : IconsConstatns.invoicePaid;
        }
        break;
    }
    return IconsConstatns.gsNotification; // Fallback icon
  }
}
