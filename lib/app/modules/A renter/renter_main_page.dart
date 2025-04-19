import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:raynaa_app/app/core/components/others/Custom_drawer.dart';
import 'package:raynaa_app/app/core/components/others/overlay_drawer.dart';
import 'package:raynaa_app/app/core/components/others/place_holder_text.dart';
import 'package:raynaa_app/app/core/components/others/renter_custom_drawer.dart';
import 'package:raynaa_app/app/core/components/others/renter_overlay_drawer.dart';
import 'package:raynaa_app/app/core/constants/fonts_family_assets_constants.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/constants/string_assets_constant.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/A%20renter/bookmark/views/renter_bookmark_view.dart';
import 'package:raynaa_app/app/modules/A%20renter/home_page/views/renter_home_page_view.dart';
import 'package:raynaa_app/app/modules/A%20renter/my%20shipment/views/renter_my_shipment_view_from_bar.dart';
import 'package:raynaa_app/app/modules/A%20renter/my%20shipment/views/renter_pending_shipment_view.dart';
import 'package:raynaa_app/app/modules/A%20renter/notification/views/renter_notification_view.dart';
import 'package:raynaa_app/app/modules/A%20renter/orders/views/renter_orders_view.dart';
import 'package:raynaa_app/app/modules/A%20driver/bookmark/views/bookmark_view.dart';
import 'package:raynaa_app/app/modules/A%20driver/home_page/views/home_page_view.dart';
import 'package:raynaa_app/app/modules/A%20driver/notification/views/notification_view.dart';
import 'package:raynaa_app/app/modules/A%20driver/orders/views/orders_view.dart';
import 'package:raynaa_app/app/modules/A%20driver/profile/controllers/driver_user_controller.dart';
import 'package:raynaa_app/app/modules/A%20driver/profile/views/profile_view.dart';
import 'package:raynaa_app/app/controllers/user_controller.dart';
import 'package:raynaa_app/app/modules/A%20driver/main_page_controller.dart';

class RenterMainPage extends StatelessWidget {
  final BottomNavController _controller = Get.put(BottomNavController());
  final UserController userController = Get.find<UserController>();
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  final List<Widget> _pages = [
    RenterHomePageView(),
    RenterMyShipmentViewFromBar(),
    RenterBookmarkView(),
    RenterNotificationView(),
    SizedBox(),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Scaffold(
        key: _scaffoldKey,
        drawer: RenterOverlayDrawer(),
        resizeToAvoidBottomInset:
            false, // Prevent the bottom nav from moving up when the keyboard appears
        body: _pages[_controller
            .currentIndex.value], // Display the page based on the current index

        bottomNavigationBar: Container(
          width: double.infinity,
          height: 82.h,
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.25),
                blurRadius: 6.0,
                offset: const Offset(0, 0),
              ),
            ],
          ),
          child: BottomAppBar(
            color: Color.fromARGB(
                255, 255, 255, 255), // Set the BottomAppBar color
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 0),
              child: Stack(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: <Widget>[
                      _buildNavBarItem(0, IconsConstatns.homeOrange,
                          IconsConstatns.home, StringAssetsConstants.main),
                      _buildNavBarItem(
                          1,
                          IconsConstatns.orderOrange,
                          IconsConstatns.orders,
                          StringAssetsConstants.shipments),
                      _buildNavBarItem(
                          2,
                          IconsConstatns.heartOrange,
                          IconsConstatns.favorite,
                          StringAssetsConstants.favorite),
                      _buildNavBarItem(
                          3,
                          IconsConstatns.notificationOrange,
                          IconsConstatns.notification,
                          StringAssetsConstants.notifications),
                      _buildNavBarItem(4, IconsConstatns.list,
                          IconsConstatns.list, ''), // List without label
                    ],
                  ),
                  Positioned.fill(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              _controller.changePage(0);
                            },
                            child: Container(
                              color: Colors.transparent, // Transparent tap area
                            ),
                          ),
                        ),
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              _controller.changePage(1);
                            },
                            child: Container(
                              color: Colors.transparent, // Transparent tap area
                            ),
                          ),
                        ),
                        const Expanded(child: SizedBox(width: 0)),
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              _controller.changePage(2);
                            },
                            child: Container(
                              color: Colors.transparent, // Transparent tap area
                            ),
                          ),
                        ),
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              _controller.changePage(3);
                            },
                            child: Container(
                              color: Colors.transparent, // Transparent tap area
                            ),
                          ),
                        ),
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              _scaffoldKey.currentState?.openDrawer();
                            },
                            child: Container(
                              color: Colors.transparent, // Transparent tap area
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }

  Widget _buildNavBarItem(
      int index, String activeIcon, String inactiveIcon, String label) {
    final isActive = _controller.currentIndex.value == index;

    return GestureDetector(
      onTap: () {
        _controller.changePage(index); // Navigate to the corresponding page
      },
      child: SizedBox(
        height: 60.h,
        width: 70.w, // Fixed width
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: 4.h), // Fixed spacing above icons
            SvgPicture.asset(
              isActive ? activeIcon : inactiveIcon,
            ),
            SizedBox(height: 1.8.h),
            if (label.isNotEmpty)
              isActive
                  ? placeHolderText(
                      color: MainColors.primaryColor,
                      text: label,
                      fontSize: 14.sp,
                      fontFamily: FontsFamilyAssetsConstants.extraBold,
                    )
                  : Container(),
          ],
        ),
      ),
    );
  }
}
