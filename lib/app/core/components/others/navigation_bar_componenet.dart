// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:get/get.dart';
// import 'package:raynaa_app/app/core/components/others/Custom_drawer.dart';
// import 'package:raynaa_app/app/core/components/others/overlay_drawer.dart';
// import 'package:raynaa_app/app/core/components/others/renter_custom_drawer.dart';
// import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
// import 'package:raynaa_app/app/core/styles/colors.dart';
// import 'package:raynaa_app/app/modules/A%20renter/bookmark/views/renter_bookmark_view.dart';
// import 'package:raynaa_app/app/modules/A%20renter/home_page/views/renter_home_page_view.dart';
// import 'package:raynaa_app/app/modules/A%20renter/notification/views/renter_notification_view.dart';
// import 'package:raynaa_app/app/modules/A%20renter/orders/views/renter_orders_view.dart';
// import 'package:raynaa_app/app/modules/A%20driver/bookmark/views/bookmark_view.dart';
// import 'package:raynaa_app/app/modules/A%20driver/home_page/views/home_page_view.dart';
// import 'package:raynaa_app/app/modules/A%20driver/notification/views/notification_view.dart';
// import 'package:raynaa_app/app/modules/A%20driver/orders/views/orders_view.dart';
// import 'package:raynaa_app/app/modules/A%20driver/profile/controllers/driver_user_controller.dart';
// import 'package:raynaa_app/app/modules/A%20driver/profile/views/profile_view.dart';
// import 'package:raynaa_app/app/controllers/user_controller.dart';
// import 'package:raynaa_app/app/modules/A%20driver/main_page_controller.dart';

// class NavigationBarComponenet extends StatelessWidget {
//   final BottomNavController _controller = Get.put(BottomNavController());
//   final UserController userController =
//       Get.find<UserController>();

//   final List<Widget> _pages = [
//     RenterHomePageView(),
//     RenterOrdersView(),
//     RenterBookmarkView(),
//     RenterNotificationView(),
    
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Obx(() {
//       return Scaffold(
//         resizeToAvoidBottomInset: false, // Prevent the bottom nav from moving up when the keyboard appears
//         body: _pages[_controller.currentIndex.value], // Display the page based on the current index

//         bottomNavigationBar: SizedBox(
//           height: 80.h,
//           child: BottomAppBar(
//             color: Color.fromARGB(255, 255, 255, 255), // Set the BottomAppBar color
//             child: Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 0),
//               child: Stack(
//                 children: [
//                   Row(
//                     mainAxisSize: MainAxisSize.max,
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: <Widget>[
//                       GestureDetector(
//                         onTap: () {
//                           _controller.changePage(0); // Navigate to Home
//                         },
//                         child: Column(
//                           mainAxisSize: MainAxisSize.min,
//                           children: [
//                             SizedBox(
//                                 height: _controller.currentIndex.value == 0
//                                     ? 4.h
//                                     : 9.h),
//                             SvgPicture.asset(
//                               IconsConstatns.home, // Home icon
//                               color: _controller.currentIndex.value == 0
//                                   ? MainColors.primaryColor
//                                   : Colors.black,
//                             ),
//                             const SizedBox(height: 4),
//                             _controller.currentIndex.value == 0
//                                 ? Container(
//                                     width: 18.w,
//                                     height: 5.h,
//                                     decoration: BoxDecoration(
//                                       borderRadius: BorderRadius.circular(5),
//                                       color: MainColors.primaryColor,
//                                     ),
//                                   )
//                                 : const SizedBox.shrink(),
//                           ],
//                         ),
//                       ),
//                       GestureDetector(
//                         onTap: () {
//                           _controller.changePage(1); // Navigate to Orders
//                         },
//                         child: Column(
//                           mainAxisSize: MainAxisSize.min,
//                           children: [
//                             SizedBox(
//                                 height: _controller.currentIndex.value == 1
//                                     ? 4.h
//                                     : 9.h),
//                             SvgPicture.asset(
//                               IconsConstatns.orders, // Orders icon
//                               color: _controller.currentIndex.value == 1
//                                   ? MainColors.primaryColor
//                                   : Colors.black,
//                             ),
//                             const SizedBox(height: 4),
//                             _controller.currentIndex.value == 1
//                                 ? Container(
//                                     width: 18.w,
//                                     height: 5.h,
//                                     decoration: BoxDecoration(
//                                       borderRadius: BorderRadius.circular(5),
//                                       color: MainColors.primaryColor,
//                                     ),
//                                   )
//                                 : const SizedBox.shrink(),
//                           ],
//                         ),
//                       ),
//                       GestureDetector(
//                         onTap: () {
//                           _controller.changePage(2); // Navigate to Bookmark
//                         },
//                         child: Column(
//                           mainAxisSize: MainAxisSize.min,
//                           children: [
//                             SizedBox(
//                                 height: _controller.currentIndex.value == 2
//                                     ? 4.h
//                                     : 9.h),
//                             SvgPicture.asset(
//                               IconsConstatns.favorite, // Bookmark icon
//                               color: _controller.currentIndex.value == 2
//                                   ? MainColors.primaryColor
//                                   : Colors.black,
//                             ),
//                             const SizedBox(height: 4),
//                             _controller.currentIndex.value == 2
//                                 ? Container(
//                                     width: 18.w,
//                                     height: 5.h,
//                                     decoration: BoxDecoration(
//                                       borderRadius: BorderRadius.circular(5),
//                                       color: MainColors.primaryColor,
//                                     ),
//                                   )
//                                 : const SizedBox.shrink(),
//                           ],
//                         ),
//                       ),
                     
//                       GestureDetector(
//                         onTap: () {
//                           _controller.changePage(3); // Navigate to Notifications
//                         },
//                         child: Column(
//                           mainAxisSize: MainAxisSize.min,
//                           children: [
//                             SizedBox(
//                                 height: _controller.currentIndex.value == 3
//                                     ? 4.h
//                                     : 9.h),
//                             SvgPicture.asset(
//                               IconsConstatns.notification, // Notification icon
//                               color: _controller.currentIndex.value == 3
//                                   ? MainColors.primaryColor
//                                   : Colors.black,
//                             ),
//                             const SizedBox(height: 4),
//                             _controller.currentIndex.value == 3
//                                 ? Container(
//                                     width: 18.w,
//                                     height: 5.h,
//                                     decoration: BoxDecoration(
//                                       borderRadius: BorderRadius.circular(5),
//                                       color: MainColors.primaryColor,
//                                     ),
//                                   )
//                                 : const SizedBox.shrink(),
//                           ],
//                         ),
//                       ),
//                       GestureDetector(
//                         onTap: () {
//                           _controller.changePage(4); // Navigate to Profile
                          
//                         },
//                         child: Column(
//                           mainAxisSize: MainAxisSize.min,
//                           children: [
//                             SizedBox(
//                                 height: _controller.currentIndex.value == 4
//                                     ? 4.h
//                                     : 9.h),
//                             SvgPicture.asset(
//                               IconsConstatns.list, // Profile icon
//                               color: _controller.currentIndex.value == 4
//                                   ? MainColors.primaryColor
//                                   : Colors.black,
//                             ),
//                             const SizedBox(height: 4),
//                             _controller.currentIndex.value == 4
//                                 ? Container(
//                                     width: 18.w,
//                                     height: 5.h,
//                                     decoration: BoxDecoration(
//                                       borderRadius: BorderRadius.circular(5),
//                                       color: MainColors.primaryColor,
//                                     ),
//                                   )
//                                 : const SizedBox.shrink(),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                   Positioned.fill(
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: <Widget>[
//                         Expanded(
//                           child: GestureDetector(
//                             onTap: () {
//                               _controller.changePage(0);
//                             },
//                             child: Container(
//                               color: Colors.transparent, // Transparent tap area
//                             ),
//                           ),
//                         ),
//                         Expanded(
//                           child: GestureDetector(
//                             onTap: () {
//                               _controller.changePage(1);
//                             },
//                             child: Container(
//                               color: Colors.transparent, // Transparent tap area
//                             ),
//                           ),
//                         ),
//                         const Expanded(child: SizedBox(width: 0)),
//                         Expanded(
//                           child: GestureDetector(
//                             onTap: () {
//                               _controller.changePage(2);
//                             },
//                             child: Container(
//                               color: Colors.transparent, // Transparent tap area
//                             ),
//                           ),
//                         ),
//                         Expanded(
//                           child: GestureDetector(
//                             onTap: () {
//                               _controller.changePage(3);
//                             },
//                             child: Container(
//                               color: Colors.transparent, // Transparent tap area
//                             ),
//                           ),
//                         ),
//                         Expanded(
//                           child: GestureDetector(
//                             onTap: () {
//                               showDialog(
//                                 context: context,
//                                 barrierColor: Colors.black
//                                     .withOpacity(0.5), // Dimming effect
//                                 barrierDismissible:
//                                     true, // Close on background tap
//                                 builder: (context) =>  OverlayDrawer(),
//                               );
//                             },
//                             child: Container(
//                               color: Colors.transparent, // Transparent tap area
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       );
//     });
//   }
// }
