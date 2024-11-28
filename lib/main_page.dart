import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:intl/number_symbols_data.dart';
import 'package:raynaa_app/app/core/constants/icons_constatns.dart';
import 'package:raynaa_app/app/core/styles/colors.dart';
import 'package:raynaa_app/app/modules/bookmark/views/bookmark_view.dart';
import 'package:raynaa_app/app/modules/category/controllers/category_controller.dart';
import 'package:raynaa_app/app/modules/home_page/controllers/company_controller.dart';
import 'package:raynaa_app/app/modules/home_page/views/home_page_view.dart';
import 'package:raynaa_app/app/modules/notification/views/notification_view.dart';
import 'package:raynaa_app/app/modules/notification/views/notification_yacine_view.dart.dart';
import 'package:raynaa_app/app/modules/profile/controllers/user_controller.dart';
import 'package:raynaa_app/app/modules/profile/views/profile_view.dart';
import 'package:raynaa_app/app/modules/raynaalik/views/raynaalik_view.dart';
import 'package:raynaa_app/main_page_controller.dart';

class MainPage extends StatelessWidget {
  final BottomNavController _controller = Get.put(BottomNavController());
  final UserController userController = Get.put(UserController());
  final CategoryController categoryController = Get.put(CategoryController());
  final CompanyController companyController = Get.put(CompanyController());

  final List<Widget> _pages = [
    HomeView(),
    BookmarkView(),
    NotificationsView(),
    ProfileView(),
    RaynaalikView(),
  ];

  @override
  Widget build(BuildContext context) {
    categoryController.fetchCategories();
    return Obx(() {
      return Scaffold(
        resizeToAvoidBottomInset:
            false, // Prevent the bottom nav from moving up when the keyboard appears
        body: _pages[_controller.currentIndex.value],
        floatingActionButton: Container(
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(20).r),
          child: SizedBox(
            height: 80.h,
            width: 80.w,
            child: RawMaterialButton(
              highlightColor: Colors.transparent, // Remove the highlight color
              splashColor: Colors.transparent, // Remove the splash color
              focusColor: Colors.transparent, // Remove the focus color
              hoverColor: Colors.transparent,

              onPressed: () {
                _controller.changePage(4);
                companyController.fetchCompaniesRaynaaLik();
              },
              child: Padding(
                padding:
                    const EdgeInsets.all(0.0), // Adjust the padding as needed
                child: SvgPicture.asset(
                  IconsConstatns.raynaaLik,
                  height: 80.h,
                  width: 80.w, // Replace with your SVG asset path
                  // Change the color if needed
                ),
              ),
            ),
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        bottomNavigationBar: SizedBox(
          height: 80.h,
          child: BottomAppBar(
            color: Color.fromARGB(
                255, 255, 255, 255), // Set the BottomAppBar color
            shape: const CircularNotchedRectangle(),
            notchMargin: 0.0,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 0),
              child: Stack(
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      GestureDetector(
                        onTap: () {
                          _controller.changePage(0);
                        },
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SizedBox(height:_controller.currentIndex.value == 0? 4.h:9.h),
                            SvgPicture.asset(
                              IconsConstatns.home, // Placeholder for home icon
                              color: _controller.currentIndex.value == 0
                                  ? MainColors.primaryColor
                                  : Colors.grey,
                            ),
                            const SizedBox(
                                height: 4), // Space between icon and dot
                            _controller.currentIndex.value == 0
                                ? Container(
                                    width: 18.w,
                                    height: 5.h,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(5),
                                      color: MainColors.primaryColor,
                                      shape: BoxShape.rectangle,
                                    ),
                                  )
                                : const SizedBox
                                    .shrink(), // Empty space when not selected
                          ], // Empty space when not selected
                          
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          _controller.changePage(1);
                          
                        },
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SizedBox(height:_controller.currentIndex.value == 1? 4.h:9.h),
                            SvgPicture.asset(
                              IconsConstatns
                                  .archive, // Placeholder for bookmark icon
                              color: _controller.currentIndex.value == 1
                                  ? MainColors.primaryColor
                                  : Colors.grey,
                            ),
                            const SizedBox(
                                height: 4), // Space between icon and dot
                            _controller.currentIndex.value == 1
                                ?Container(
                                    width: 18.w,
                                    height: 5.h,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(5),
                                      color: MainColors.primaryColor,
                                      shape: BoxShape.rectangle,
                                    ),
                                  )
                                : const SizedBox
                                    .shrink(), // Empty space when not selected
                          ],
                        ),
                      ),
                      const SizedBox(width: 0), // Space for the FAB
                      GestureDetector(
                        onTap: () {
                          _controller.changePage(2);
                        },
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SizedBox(height:_controller.currentIndex.value == 2? 4.h:9.h),
                            SvgPicture.asset(
                              IconsConstatns
                                  .notification, // Placeholder for notifications icon
                              color: _controller.currentIndex.value == 2
                                  ? MainColors.primaryColor
                                  : Colors.grey,
                            ),
                            const SizedBox(
                                height: 4), // Space between icon and dot
                            _controller.currentIndex.value == 2
                                ? Container(
                                    width: 18.w,
                                    height: 5.h,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(5),
                                      color: MainColors.primaryColor,
                                      shape: BoxShape.rectangle,
                                    ),
                                  )
                                : const SizedBox
                                    .shrink(), // Empty space when not selected
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          _controller.changePage(3);
                          userController.fetchUser();
                        },
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SizedBox(height:_controller.currentIndex.value == 3? 4.h:9.h),
                            SvgPicture.asset(
                              IconsConstatns
                                  .user, // Placeholder for person icon
                              color: _controller.currentIndex.value == 3
                                  ? MainColors.primaryColor
                                  : Colors.grey,
                            ),
                            const SizedBox(
                                height: 4), // Space between icon and dot
                            _controller.currentIndex.value == 3
                                ? Container(
                                    width: 18.w,
                                    height: 5.h,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(5),
                                      color: MainColors.primaryColor,
                                      shape: BoxShape.rectangle,
                                    ),
                                  )
                                : const SizedBox
                                    .shrink(), // Empty space when not selected
                          ],
                        ),
                      ),
                    ],
                  ),
                  // Add transparent hit areas (Positioned widgets) for easy tapping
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
                              color: Colors
                                  .transparent, // Transparent tap area for home icon
                            ),
                          ),
                        ),
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              _controller.changePage(1);
                              companyController.fetchCompaniesBookmarks();
                            },
                            child: Container(
                              color: Colors
                                  .transparent, // Transparent tap area for bookmark icon
                            ),
                          ),
                        ),
                        const Expanded(
                            child: SizedBox(width: 0)), // Space for FAB
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              _controller.changePage(2);
                            },
                            child: Container(
                              color: Colors
                                  .transparent, // Transparent tap area for notification icon
                            ),
                          ),
                        ),
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              _controller.changePage(3);
                            },
                            child: Container(
                              color: Colors
                                  .transparent, // Transparent tap area for person icon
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
        extendBody: true, // Extend the body behind the BottomAppBar
      );
    });
  }
}
