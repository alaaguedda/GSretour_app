// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:intl/intl.dart';
// import 'package:get/get.dart';
// import 'package:raynaa_app/app/core/components/others/robot_lottie_compoenet.dart';
// import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
// import 'package:raynaa_app/app/core/constants/images_constants.dart';
// import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
// import 'package:raynaa_app/app/core/styles/animation_all_direction.dart';
// import 'package:raynaa_app/app/core/styles/colors.dart';
// import 'package:raynaa_app/app/core/utils/translation_util.dart';
// import 'package:raynaa_app/app/modules/A%20renter/notification/controllers/renter_notifications_controller.dart';
// import 'package:raynaa_app/app/modules/A%20driver/notification/controllers/notifications_controller.dart';
// import 'package:raynaa_app/app/modules/A%20driver/notification/views/notification_card_component.dart';
// import 'package:raynaa_app/app/modules/A%20driver/notification/views/notifications_shimmer_component.dart';

// class RenterNotificationYacineView extends GetView<RenterNotificationsController> {
//   final RenterNotificationsController  controller = Get.put(RenterNotificationsController());
//   RenterNotificationYacineView({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Stack(children: [
//         Positioned.fill(
//           child: SvgPicture.asset(
//             ImagesConstants.splash,
//             fit: BoxFit.cover,
//           ),
//         ),
//         RefreshIndicator(
//           color: MainColors.primaryColor,
//           backgroundColor: MainColors.whiteColor,
//           onRefresh: () async {
//             await controller.getAllNotification();
//           },
//           child: Column(
//             children: [
//               SizedBox(height: 70.h),
//               Container(
//                 height: 70.h,
//                 color: Colors.transparent,
//                 child: Padding(
//                   padding: const EdgeInsets.all(0.0),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       SizedBox(width: 60.w),
//                       Text(
//                         StringAssetsConstants.notifications,
//                         style: TextStyle(
//                           fontSize: 25.sp,
//                           fontFamily: FontsFamilyAssetsConstants.extraBold,
//                           color: Colors.black,
//                         ),
//                       ),
//                       SizedBox(width: 50.w),
//                     ],
//                   ),
//                 ),
//               ),
//               Expanded(
//                 child: Obx(() {
//                   return (controller.isLoadingGetNotifications() &&
//                           (controller.notificationsData()?.data ?? []).isEmpty)
//                       ? ListView.separated(
//                           padding: EdgeInsets.only(top: 30.h, bottom: 170.h),
//                           itemBuilder: (context, index) {
//                             return const NotificationsShimmerComponent(
//                               isExpanded: true,
//                             );
//                           },
//                           separatorBuilder: (context, index) =>
//                               SizedBox(height: 25.h),
//                           itemCount: 8,
//                         )
//                       : (controller.notificationsData()?.data ?? []).isEmpty
//                           ? Column(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               Container(
//                                   height: 450.h,
//                                   width: 320.w,
//                                   child: RobotLottieCompoenet(
//                                     text: StringAssetsConstants.noNotificationsForNow,
//                                     fontsize: 21.sp,
//                                   ),
//                                 ),
//                                 SizedBox(height: 100.h,)
//                             ],
//                           )
//                           : ListView.builder(
//                               padding: EdgeInsets.only(bottom: 30.h),
//                               controller:
//                                   controller.notificationsScrollController,
//                               itemCount: (controller
//                                           .notificationsData()
//                                           ?.data
//                                           ?.length ??
//                                       0) +
//                                   1, // Add 1 for the SizedBox
//                               itemBuilder: (context, index) {
//                                 // Check if it's the last item in the list
//                                 if (index ==
//                                     controller
//                                         .notificationsData()!
//                                         .data!
//                                         .length) {
//                                   return SizedBox(
//                                       height: 80
//                                           .h); // Adjust height as needed for empty space
//                                 }

//                                 final notification = controller
//                                     .notificationsData()!
//                                     .data![index];
//                                 final isDifferentDay = index > 0 &&
//                                     DateFormat('dd-MM-yyyy').format(
//                                             DateTime.parse(
//                                                 notification.createdAt!)) !=
//                                         DateFormat('dd-MM-yyyy').format(
//                                             DateTime.parse(controller
//                                                 .notificationsData()!
//                                                 .data![index - 1]
//                                                 .createdAt!));

//                                 return Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     if (isDifferentDay || index == 0)
//                                       Padding(
//                                         padding: EdgeInsets.symmetric(
//                                             vertical: 20.h, horizontal: 10.w),
//                                         child: Text(
//                                           "${DateFormat('EEEE', TranslationUtil.currentLang?.languageCode).format(DateTime.parse(notification.createdAt!))}, ${DateFormat('d').format(DateTime.parse(notification.createdAt!))} ${DateFormat('MMMM', TranslationUtil.currentLang?.languageCode).format(DateTime.parse(notification.createdAt!))} ${DateFormat('y').format(DateTime.parse(notification.createdAt!))}",
//                                           style: TextStyle(
//                                             fontFamily:
//                                                 FontsFamilyAssetsConstants.bold,
//                                           ),
//                                           textAlign: TextAlign.start,
//                                         ),
//                                       ),
//                                     AnimationAllDirection(
//                                       direction:
//                                           Get.locale?.languageCode == 'ar'
//                                               ? Direction.right
//                                               : Direction.left,
//                                       howFar: 500.h,
//                                       delay: index * 10 + 300,
//                                       child: NotificationCardComponent(
//                                         isRead: notification.readAt != null,
//                                         notification: notification,
//                                         deleteNotification: (notificationId) =>
//                                             controller.deleteNotification(
//                                                 notificationId),
//                                       ),
//                                     ),
//                                     SizedBox(height: 5.r),
//                                   ],
//                                 );
//                               },
//                             );
//                 }),
//               ),
//             ],
//           ),
//         ),
//       ]),
//     );
//   }
// }
